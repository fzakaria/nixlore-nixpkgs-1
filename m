From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 28 Jun 2024 11:49:48 +0000
Message-ID: <272380.rc1658619890@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1657713289@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1657713289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1658619890
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,158 @@
> [...]
> +  echo y | ${jdk}/bin/keytool -importcert -file ca.cer -alias alias -keystore keystore -storepass "$MITM_CACHE_KS_PWD"
> +  export MITM_CACHE_KEYSTORE="$PWD/keystore"
> +  popd
> +  ${preBuildNoSandbox}
> +  # nsjail isn't necessary, it's only used to prevent messy build scripts from touching ~
> +  ${nsjail}/bin/nsjail \
> +    -N --keep_caps --chroot / --disable_rlimits \
> +    -T /home -T /root -R ${path} \

@chayleaf

I converted the `gradleScript` from `writeScript` to `writeShellApplication`, which not only looks better imo, but was also necessary in order to replace nsjail with bubblewrap.

I don't know how better bubblewrap is compared to nsjail, but it could be a viable alternative.

 0001-Rewrite-gradleScript.patch
```diff
diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
index 5d18092754e0..c76f8507ac57 100644
--- a/pkgs/build-support/gradle/update-deps.nix
+++ b/pkgs/build-support/gradle/update-deps.nix
@@ -3,8 +3,10 @@
 , stdenv
 , writeScript
 , writeShellScript
+, writeShellApplication
 , nix
 , gradle
+, coreutils
 , openssl
 , mitm-cache
 , jdk
@@ -44,49 +46,60 @@
 
 let
   mitmCachePortBash =
-    if mitmCachePort != null then "${toString mitmCachePort}"
-    else "$(${python3.pkgs.ephemeral-port-reserve}/bin/ephemeral-port-reserve 127.0.0.1)";
-  keep = [ "MITM_CACHE_PORT" "MITM_CACHE_KEYSTORE" "MITM_CACHE_KS_PWD" "MITM_CACHE_CA" ];
-  availablePackages' = map (drv: ''(builtins.storePath "${drv}")'') availablePackages;
-  gradleScript = writeScript "gradle-commands.sh" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell --pure ${lib.concatMapStringsSep " " (x: "--keep ${x}") keep} -i bash -p coreutils ${lib.concatStringsSep " " availablePackages'}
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
+    if mitmCachePort != null then
+      "${toString mitmCachePort}"
+    else
+      "$(${python3.pkgs.ephemeral-port-reserve}/bin/ephemeral-port-reserve 127.0.0.1)";
+  keep = [
+    "MITM_CACHE_PORT"
+    "MITM_CACHE_KEYSTORE"
+    "MITM_CACHE_KS_PWD"
+    "MITM_CACHE_CA"
+  ];
+  gradleScript = writeShellApplication {
+    name = "gradle-commands.sh";
+    runtimeInputs = availablePackages ++ [ coreutils ];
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
-- 
2.45.1
```
 0002-Replace-nsjail-with-bubblewrap.patch
```diff
diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
index c76f8507ac57..0c1dea1d0673 100644
--- a/pkgs/build-support/gradle/update-deps.nix
+++ b/pkgs/build-support/gradle/update-deps.nix
@@ -10,7 +10,7 @@
 , openssl
 , mitm-cache
 , jdk
-, nsjail
+, bubblewrap
 , path
 , python3
 }:
@@ -50,12 +50,6 @@ let
       "${toString mitmCachePort}"
     else
       "$(${python3.pkgs.ephemeral-port-reserve}/bin/ephemeral-port-reserve 127.0.0.1)";
-  keep = [
-    "MITM_CACHE_PORT"
-    "MITM_CACHE_KEYSTORE"
-    "MITM_CACHE_KS_PWD"
-    "MITM_CACHE_CA"
-  ];
   gradleScript = writeShellApplication {
     name = "gradle-commands.sh";
     runtimeInputs = availablePackages ++ [ coreutils ];
@@ -149,13 +143,18 @@ writeShellScript "fetch-deps.sh" ''
   export MITM_CACHE_KEYSTORE="$PWD/keystore"
   popd
   ${preBuildNoSandbox}
-  # nsjail isn't necessary, it's only used to prevent messy build scripts from touching ~
-  ${nsjail}/bin/nsjail \
-    -N --keep_caps --chroot / --disable_rlimits \
-    -T /home -T /root -B /tmp -R ${path} \
-    ${lib.escapeShellArgs (map (x: "-E${x}") keep)} \
-    -E NIX_PATH=nixpkgs=${path} \
-    ${gradleScript} "$source"
+  # bubblewrap isn't necessary, it's only used to prevent messy build scripts from touching ~
+  ${bubblewrap}/bin/bwrap \
+    --ro-bind /nix /nix \
+    --bind-try /tmp /tmp \
+    --share-net \
+    --clearenv \
+    --setenv NIX_PATH nixpkgs="${toString ./.}" \
+    --setenv MITM_CACHE_PORT $MITM_CACHE_PORT \
+    --setenv MITM_CACHE_KEYSTORE $MITM_CACHE_KEYSTORE \
+    --setenv MITM_CACHE_KS_PWD $MITM_CACHE_KS_PWD \
+    --setenv MITM_CACHE_CA $MITM_CACHE_CA \
+    "${gradleScript}/bin/gradle-commands.sh" "$source"
   ${postBuildNoSandbox}
   kill -SIGINT "$MITM_CACHE_PID"
   for i in {0..20}; do
-- 
2.45.1
```
That said, I don't know if it's necessary to bind `/home` and `/root` in the first place as we're mainly working with things in `/nix/store` and `/tmp`.
