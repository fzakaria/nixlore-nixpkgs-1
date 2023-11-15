From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wp-cli: allow overriding entire config file
Date: Wed, 15 Nov 2023 21:05:15 +0000
Message-ID: <267744.patch.0d02989b653d@nixpkgs.nixlore.dev>
In-Reply-To: <267744@nixpkgs.nixlore.dev>
References: <267744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267744/commits/0d02989b653d94c88fc7209213c627c6467493b2
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wp-cli/package.nix        | 80 +++++++++++++++++++++++
 pkgs/development/tools/wp-cli/default.nix | 59 -----------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 80 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/wp/wp-cli/package.nix
 delete mode 100644 pkgs/development/tools/wp-cli/default.nix

diff --git a/pkgs/by-name/wp/wp-cli/package.nix b/pkgs/by-name/wp/wp-cli/package.nix
new file mode 100644
index 000000000000..396930d858e8
--- /dev/null
+++ b/pkgs/by-name/wp/wp-cli/package.nix
@@ -0,0 +1,80 @@
+{ stdenv
+, lib
+, fetchurl
+, formats
+, installShellFiles
+, makeWrapper
+, php
+, phpIniFile ? null
+}:
+
+let
+  version = "2.9.0";
+
+  completion = fetchurl {
+    url = "https://raw.githubusercontent.com/wp-cli/wp-cli/v${version}/utils/wp-completion.bash";
+    hash = "sha256-RDygYQzK6NLWrOug7EqnkpuH7Wz1T2Zq/tGNZjoYo5U=";
+  };
+
+  ini =
+    if phpIniFile == null
+    then
+      (formats.ini { }).generate "php.ini"
+        {
+          PHP.memory_limit = -1; # no limit as composer uses a lot of memory
+          Phar."phar.readonly" = "Off";
+        }
+    else phpIniFile;
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wp-cli";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://github.com/wp-cli/wp-cli/releases/download/v${version}/wp-cli-${version}.phar";
+    hash = "sha256-r2t8zCHtCQfLUE21oFnw4SAReQWmAXv91Ddc7jyT2GQ=";
+  };
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [ installShellFiles makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 ${finalAttrs.src} $out/share/wp-cli/wp-cli.phar
+    install -Dm444 ${ini}            $out/etc/${ini.name}
+    installShellCompletion --bash --name wp ${completion}
+
+    makeWrapper ${lib.getExe php} $out/bin/${finalAttrs.meta.mainProgram} \
+      --set-default XDG_CACHE_HOME \$HOME/.cache \
+      --set-default XDG_CONFIG_HOME \$HOME/.config \
+      --set-default XDG_DATA_HOME \$HOME/.local/share \
+      --set-default WP_CLI_CONFIG_PATH \$XDG_CONFIG_HOME}/wp-cli \
+      --set-default WP_CLI_PACKAGES_DIR \$XDG_DATA_HOME/wp-cli \
+      --set-default WP_CLI_CACHE_DIR \$XDG_CACHE_HOME/wp-cli \
+      --add-flags "-c $out/etc/${ini.name}" \
+      --add-flags "-f $out/share/wp-cli/wp-cli.phar" \
+      --add-flags "--"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    $out/bin/wp --info
+  '';
+
+  meta = with lib; {
+    description = "A command line interface for WordPress";
+    homepage = "https://wp-cli.org";
+    license = licenses.mit;
+    maintainers = with maintainers; [ peterhoeg ];
+    platforms = platforms.all;
+    mainProgram = "wp";
+  };
+})
diff --git a/pkgs/development/tools/wp-cli/default.nix b/pkgs/development/tools/wp-cli/default.nix
deleted file mode 100644
index c840be21cb49..000000000000
--- a/pkgs/development/tools/wp-cli/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ stdenv
-, lib
-, fetchurl
-, formats
-, installShellFiles
-, makeWrapper
-, php
-}:
-
-let
-  version = "2.9.0";
-
-  completion = fetchurl {
-    url = "https://raw.githubusercontent.com/wp-cli/wp-cli/v${version}/utils/wp-completion.bash";
-    hash = "sha256-RDygYQzK6NLWrOug7EqnkpuH7Wz1T2Zq/tGNZjoYo5U=";
-  };
-
-  ini = (formats.ini { }).generate "php.ini" {
-    PHP.memory_limit = -1; # no limit as composer uses a lot of memory
-    Phar."phar.readonly" = "Off";
-  };
-
-in
-stdenv.mkDerivation rec {
-  pname = "wp-cli";
-  inherit version;
-
-  src = fetchurl {
-    url = "https://github.com/wp-cli/wp-cli/releases/download/v${version}/${pname}-${version}.phar";
-    hash = "sha256-r2t8zCHtCQfLUE21oFnw4SAReQWmAXv91Ddc7jyT2GQ=";
-  };
-
-  nativeBuildInputs = [ installShellFiles makeWrapper ];
-
-  buildCommand = ''
-    dir=$out/share/wp-cli
-    install -Dm444 ${src}        $dir/wp-cli
-    install -Dm444 ${ini}        $dir/php.ini
-    installShellCompletion --bash --name wp ${completion}
-
-    mkdir -p $out/bin
-    makeWrapper ${lib.getBin php}/bin/php $out/bin/wp \
-      --add-flags "-c $dir/php.ini" \
-      --add-flags "-f $dir/wp-cli" \
-      --add-flags "--"
-
-    # this is a very basic run test
-    $out/bin/wp --info >/dev/null
-  '';
-
-  meta = with lib; {
-    description = "A command line interface for WordPress";
-    homepage = "https://wp-cli.org";
-    license = licenses.mit;
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms = platforms.all;
-    mainProgram = "wp";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a0e53206b9e4..500c65747e02 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36530,8 +36530,6 @@ with pkgs;
 
   wp4nix = callPackage ../development/tools/wp4nix { };
 
-  wp-cli = callPackage ../development/tools/wp-cli { };
-
   wsjtx = qt5.callPackage ../applications/radio/wsjtx { };
 
   wxhexeditor = callPackage ../applications/editors/wxhexeditor {
