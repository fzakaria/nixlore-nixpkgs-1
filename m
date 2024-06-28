From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 28 Jun 2024 22:52:49 +0000
Message-ID: <272380.rc1659389601@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1658612366@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1658612366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1659389601
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,168 @@
> [...]
> +    if mitmCachePort != null then "${toString mitmCachePort}"
> +    else "$(${python3.pkgs.ephemeral-port-reserve}/bin/ephemeral-port-reserve 127.0.0.1)";
> +  keep = [ "MITM_CACHE_PORT" "MITM_CACHE_KEYSTORE" "MITM_CACHE_KS_PWD" "MITM_CACHE_CA" ];
> +  # FIXME: storePath isn't allowed in pure evaluation mode. Is there a better way of pinning the dependencies?
> +  availablePackages' = map (drv: ''(builtins.storePath "${drv}")'') (availablePackages ++ [ bash coreutils ]);
> +  gradleScript = writeScript "gradle-commands.sh" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell --pure ${lib.concatMapStringsSep " " (x: "--keep ${x}") keep} -i bash -p ${lib.concatStringsSep " " availablePackages'}

Unless there is an easier approach, I suggest using `writeShellApplication` as per my [previous comment](https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1658619890), since you can just add dependencies to `runtimeInputs`:

 gradleScript.patch
```diff
diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
index 46a1a4e6c7b9..fa41da586ce2 100644
--- a/pkgs/build-support/gradle/update-deps.nix
+++ b/pkgs/build-support/gradle/update-deps.nix
@@ -3,6 +3,7 @@
 , stdenv
 , writeScript
 , writeShellScript
+, writeShellApplication
 , nix
 , gradle
 , openssl
@@ -51,47 +52,50 @@ let
     if mitmCachePort != null then "${toString mitmCachePort}"
     else "$(${python3.pkgs.ephemeral-port-reserve}/bin/ephemeral-port-reserve 127.0.0.1)";
   keep = [ "MITM_CACHE_PORT" "MITM_CACHE_KEYSTORE" "MITM_CACHE_KS_PWD" "MITM_CACHE_CA" ];
-  # FIXME: storePath isn't allowed in pure evaluation mode. Is there a better way of pinning the dependencies?
-  availablePackages' = map (drv: ''(builtins.storePath "${drv}")'') (availablePackages ++ [ bash coreutils ]);
-  gradleScript = writeScript "gradle-commands.sh" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell --pure ${lib.concatMapStringsSep " " (x: "--keep ${x}") keep} -i bash -p ${lib.concatStringsSep " " availablePackages'}
-    set -eo pipefail
-    source="$1"
-    gradleArgs=(
-      ${lib.escapeShellArgs gradleFlags}
-      --no-daemon
-      --console plain
-      --init-script ${./init-deps.gradle}
-      -Dhttp.proxyHost="127.0.0.1"
-      -Dhttps.proxyHost="127.0.0.1"
-      -Dhttp.proxyPort="$MITM_CACHE_PORT"
-      -Dhttps.proxyPort="$MITM_CACHE_PORT"
-      -Djavax.net.ssl.trustStore="$MITM_CACHE_KEYSTORE"
-      -Djavax.net.ssl.trustStorePassword="$MITM_CACHE_KS_PWD"
-    )
-    unset MITM_CACHE_KEYSTORE
-    unset MITM_CACHE_KS_PWD
-    function gradle() {
-      ${gradle}/bin/gradle $gradleFlags "''${gradleFlagsArray[@]}" "''${gradleArgs[@]}" "$@"
-    }
-    export GRADLE_USER_HOME="$(mktemp -d)"
-    export TERM=dumb
-    trap "rm -rf '$GRADLE_USER_HOME'" SIGINT SIGTERM ERR EXIT
-    export http_proxy="127.0.0.1:$MITM_CACHE_PORT"
-    export https_proxy="127.0.0.1:$MITM_CACHE_PORT"
-    export NIX_SSL_CERT_FILE="$MITM_CACHE_CA"
-    export SSL_CERT_FILE="$MITM_CACHE_CA"
-    SRC="$(mktemp -d)"
-    trap "rm -rf '$SRC'" SIGINT SIGTERM ERR EXIT
-    cp -r "$source/src" "$SRC/"
-    chmod -R +w "$SRC/src"
-    cd "$SRC/src"
-    source "$source/script"
-    ${preBuild}
-    ${gradleCommands}
-    ${postBuild}
-  '';
+  gradleScript = writeShellApplication {
+    name = "gradle-commands.sh";
+    runtimeInputs = [ coreutils ] ++ availablePackages;
+    text = ''
+      set +o nounset
+      source="$1"
+      gradleArgs=(
+        ${lib.escapeShellArgs gradleFlags}
+        --no-daemon
+        --console plain
+        --init-script ${./init-deps.gradle}
+        -Dhttp.proxyHost="127.0.0.1"
+        -Dhttps.proxyHost="127.0.0.1"
+        -Dhttp.proxyPort="$MITM_CACHE_PORT"
+        -Dhttps.proxyPort="$MITM_CACHE_PORT"
+        -Djavax.net.ssl.trustStore="$MITM_CACHE_KEYSTORE"
+        -Djavax.net.ssl.trustStorePassword="$MITM_CACHE_KS_PWD"
+      )
+      unset MITM_CACHE_KEYSTORE
+      unset MITM_CACHE_KS_PWD
+      function gradle() {
+        # shellcheck disable=SC2154
+        ${gradle}/bin/gradle "''${gradleFlags}" "''${gradleFlagsArray[@]}" "''${gradleArgs[@]}" "$@"
+      }
+      # shellcheck disable=SC2155
+      export GRADLE_USER_HOME="$(mktemp -d)"
+      export TERM=dumb
+      trap 'rm -rf "$GRADLE_USER_HOME"' SIGINT SIGTERM ERR EXIT
+      export http_proxy="127.0.0.1:$MITM_CACHE_PORT"
+      export https_proxy="127.0.0.1:$MITM_CACHE_PORT"
+      export NIX_SSL_CERT_FILE="$MITM_CACHE_CA"
+      export SSL_CERT_FILE="$MITM_CACHE_CA"
+      SRC="$(mktemp -d)"
+      trap 'rm -rf "$SRC"' SIGINT SIGTERM ERR EXIT
+      cp -r "$source/src" "$SRC/"
+      chmod -R +w "$SRC/src"
+      cd "$SRC/src"
+      # shellcheck disable=SC1091
+      source "$source/script"
+      ${preBuild}
+      ${gradleCommands}
+      ${postBuild}
+    '';
+  };
 in
 writeShellScript "fetch-deps.sh" ''
   set -eo pipefail
@@ -146,10 +150,9 @@ writeShellScript "fetch-deps.sh" ''
     # nsjail isn't necessary, it's only used to prevent messy build scripts from touching ~
     ${nsjail}/bin/nsjail \
       -N --keep_caps --chroot / --disable_rlimits \
-      -T /home -T /root -B /tmp -R ${toString path} \
+      -B /tmp \
       ${lib.escapeShellArgs (map (x: "-E${x}") keep)} \
-      -E NIX_PATH=nixpkgs=${toString path} \
-      ${gradleScript} "$source"
+      "${gradleScript}/bin/gradle-commands.sh" "$source"
   else
     NIX_PATH=nixpkgs=${toString path} ${gradleScript} "$source"
   fi
-- 
2.45.1
```
Also, you only really need to mount `/tmp` in the sandbox.
