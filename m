From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] deltachat-desktop: move to pkgs/by-name
Date: Wed, 14 Aug 2024 18:02:25 +0000
Message-ID: <334681.patch.491f5ebe713a@nixpkgs.nixlore.dev>
In-Reply-To: <334681@nixpkgs.nixlore.dev>
References: <334681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334681/commits/491f5ebe713a44ecd16373cd8b6233fe0f052a5e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deltachat-desktop/default.nix             | 151 -----------------
 pkgs/by-name/de/deltachat-desktop/package.nix | 152 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   5 -
 3 files changed, 152 insertions(+), 156 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
 create mode 100644 pkgs/by-name/de/deltachat-desktop/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
deleted file mode 100644
index 67e4ebcdd284..000000000000
--- a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
+++ /dev/null
@@ -1,151 +0,0 @@
-{ lib
-, buildNpmPackage
-, copyDesktopItems
-, electron
-, buildGoModule
-, esbuild
-, fetchFromGitHub
-, jq
-, deltachat-rpc-server
-, makeDesktopItem
-, makeWrapper
-, noto-fonts-color-emoji
-, pkg-config
-, python3
-, roboto
-, sqlcipher
-, stdenv
-, CoreServices
-, testers
-, deltachat-desktop
-}:
-
-let
-  esbuild' = esbuild.override {
-    buildGoModule = args: buildGoModule (args // rec {
-      version = "0.19.12";
-      src = fetchFromGitHub {
-        owner = "evanw";
-        repo = "esbuild";
-        rev = "v${version}";
-        hash = "sha256-NQ06esCSU6YPvQ4cMsi3DEFGIQGl8Ff6fhdTxUAyGvo=";
-      };
-      vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
-    });
-  };
-in
-buildNpmPackage rec {
-  pname = "deltachat-desktop";
-  version = "1.46.5";
-
-  src = fetchFromGitHub {
-    owner = "deltachat";
-    repo = "deltachat-desktop";
-    rev = "v${version}";
-    hash = "sha256-u/2/lCQpUf5bxKPseHz6SFmiW0m9SywuA5Ng3BBnX88=";
-  };
-
-  npmDepsHash = "sha256-jnuSL0yr6E8P0Tev9rMsfCLs59WStaH19DhZe0zthmw=";
-
-  nativeBuildInputs = [
-    jq
-    makeWrapper
-    pkg-config
-    python3
-  ] ++ lib.optionals stdenv.isLinux [
-    copyDesktopItems
-  ];
-
-  buildInputs = [
-    deltachat-rpc-server
-  ] ++ lib.optionals stdenv.isDarwin [
-    CoreServices
-  ];
-
-  env = {
-    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-    ESBUILD_BINARY_PATH = "${esbuild'}/bin/esbuild";
-    USE_SYSTEM_LIBDELTACHAT = "true";
-    VERSION_INFO_GIT_REF = src.rev;
-  };
-
-  preBuild = ''
-    test \
-      $(jq -r '.packages."node_modules/@deltachat/jsonrpc-client".version' package-lock.json) \
-      = ${deltachat-rpc-server.version} \
-      || (echo "error: deltachat-rpc-server version does not match jsonrpc-client" && exit 1)
-
-    test \
-      $(jq -r '.packages."node_modules/electron".version' package-lock.json | grep -E -o "^[0-9]+") \
-      = ${lib.versions.major electron.version} \
-      || (echo 'error: electron version doesn not match package-lock.json' && exit 1)
-
-    rm node_modules/@deltachat/stdio-rpc-server-*/deltachat-rpc-server
-    ln -s ${lib.getExe deltachat-rpc-server} node_modules/@deltachat/stdio-rpc-server-linux-*
-  '';
-
-  npmBuildScript = "build4production";
-
-  installPhase = ''
-    runHook preInstall
-
-    npm prune --production
-
-    mkdir -p $out/lib/node_modules/deltachat-desktop
-    cp -r . $out/lib/node_modules/deltachat-desktop
-
-    awk '!/^#/ && NF' build/packageignore_list \
-      | xargs -I {} sh -c "rm -rf $out/lib/node_modules/deltachat-desktop/{}" || true
-
-    # required for electron to import index.js as a module
-    cp package.json $out/lib/node_modules/deltachat-desktop
-
-    install -D build/icon.png \
-      $out/share/icons/hicolor/scalable/apps/deltachat.png
-
-    ln -sf ${noto-fonts-color-emoji}/share/fonts/noto/NotoColorEmoji.ttf \
-      $out/lib/node_modules/deltachat-desktop/html-dist/fonts/noto/emoji
-    for font in $out/lib/node_modules/deltachat-desktop/html-dist/fonts/Roboto-*.ttf; do
-      ln -sf ${roboto}/share/fonts/truetype/$(basename $font) \
-        $out/lib/node_modules/deltachat-desktop/html-dist/fonts
-    done
-
-    makeWrapper ${lib.getExe electron} $out/bin/deltachat \
-      --set LD_PRELOAD ${sqlcipher}/lib/libsqlcipher${stdenv.hostPlatform.extensions.sharedLibrary} \
-      --add-flags $out/lib/node_modules/deltachat-desktop
-
-    runHook postInstall
-  '';
-
-  desktopItems = lib.singleton (makeDesktopItem {
-    name = "deltachat";
-    exec = "deltachat %u";
-    icon = "deltachat";
-    desktopName = "Delta Chat";
-    genericName = "Delta Chat";
-    comment = meta.description;
-    categories = [ "Network" "InstantMessaging" "Chat" ];
-    startupWMClass = "DeltaChat";
-    mimeTypes = [
-      "x-scheme-handler/openpgp4fpr"
-      "x-scheme-handler/dcaccount"
-      "x-scheme-handler/dclogin"
-      "x-scheme-handler/mailto"
-    ];
-  });
-
-  passthru.tests = {
-    version = testers.testVersion {
-      package = deltachat-desktop;
-    };
-  };
-
-  meta = with lib; {
-    description = "Email-based instant messaging for Desktop";
-    homepage = "https://github.com/deltachat/deltachat-desktop";
-    changelog = "https://github.com/deltachat/deltachat-desktop/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.gpl3Plus;
-    mainProgram = "deltachat";
-    maintainers = with maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/by-name/de/deltachat-desktop/package.nix b/pkgs/by-name/de/deltachat-desktop/package.nix
new file mode 100644
index 000000000000..bf70d4672a05
--- /dev/null
+++ b/pkgs/by-name/de/deltachat-desktop/package.nix
@@ -0,0 +1,152 @@
+{ lib
+, buildNpmPackage
+, copyDesktopItems
+, electron_30
+, buildGoModule
+, esbuild
+, fetchFromGitHub
+, jq
+, deltachat-rpc-server
+, makeDesktopItem
+, makeWrapper
+, noto-fonts-color-emoji
+, pkg-config
+, python3
+, roboto
+, sqlcipher
+, stdenv
+, darwin
+, testers
+, deltachat-desktop
+}:
+
+let
+  electron = electron_30;
+  esbuild' = esbuild.override {
+    buildGoModule = args: buildGoModule (args // rec {
+      version = "0.19.12";
+      src = fetchFromGitHub {
+        owner = "evanw";
+        repo = "esbuild";
+        rev = "v${version}";
+        hash = "sha256-NQ06esCSU6YPvQ4cMsi3DEFGIQGl8Ff6fhdTxUAyGvo=";
+      };
+      vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
+    });
+  };
+in
+buildNpmPackage rec {
+  pname = "deltachat-desktop";
+  version = "1.46.5";
+
+  src = fetchFromGitHub {
+    owner = "deltachat";
+    repo = "deltachat-desktop";
+    rev = "v${version}";
+    hash = "sha256-u/2/lCQpUf5bxKPseHz6SFmiW0m9SywuA5Ng3BBnX88=";
+  };
+
+  npmDepsHash = "sha256-jnuSL0yr6E8P0Tev9rMsfCLs59WStaH19DhZe0zthmw=";
+
+  nativeBuildInputs = [
+    jq
+    makeWrapper
+    pkg-config
+    python3
+  ] ++ lib.optionals stdenv.isLinux [
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    deltachat-rpc-server
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.CoreServices
+  ];
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+    ESBUILD_BINARY_PATH = "${esbuild'}/bin/esbuild";
+    USE_SYSTEM_LIBDELTACHAT = "true";
+    VERSION_INFO_GIT_REF = src.rev;
+  };
+
+  preBuild = ''
+    test \
+      $(jq -r '.packages."node_modules/@deltachat/jsonrpc-client".version' package-lock.json) \
+      = ${deltachat-rpc-server.version} \
+      || (echo "error: deltachat-rpc-server version does not match jsonrpc-client" && exit 1)
+
+    test \
+      $(jq -r '.packages."node_modules/electron".version' package-lock.json | grep -E -o "^[0-9]+") \
+      = ${lib.versions.major electron.version} \
+      || (echo 'error: electron version doesn not match package-lock.json' && exit 1)
+
+    rm node_modules/@deltachat/stdio-rpc-server-*/deltachat-rpc-server
+    ln -s ${lib.getExe deltachat-rpc-server} node_modules/@deltachat/stdio-rpc-server-linux-*
+  '';
+
+  npmBuildScript = "build4production";
+
+  installPhase = ''
+    runHook preInstall
+
+    npm prune --production
+
+    mkdir -p $out/lib/node_modules/deltachat-desktop
+    cp -r . $out/lib/node_modules/deltachat-desktop
+
+    awk '!/^#/ && NF' build/packageignore_list \
+      | xargs -I {} sh -c "rm -rf $out/lib/node_modules/deltachat-desktop/{}" || true
+
+    # required for electron to import index.js as a module
+    cp package.json $out/lib/node_modules/deltachat-desktop
+
+    install -D build/icon.png \
+      $out/share/icons/hicolor/scalable/apps/deltachat.png
+
+    ln -sf ${noto-fonts-color-emoji}/share/fonts/noto/NotoColorEmoji.ttf \
+      $out/lib/node_modules/deltachat-desktop/html-dist/fonts/noto/emoji
+    for font in $out/lib/node_modules/deltachat-desktop/html-dist/fonts/Roboto-*.ttf; do
+      ln -sf ${roboto}/share/fonts/truetype/$(basename $font) \
+        $out/lib/node_modules/deltachat-desktop/html-dist/fonts
+    done
+
+    makeWrapper ${lib.getExe electron} $out/bin/deltachat \
+      --set LD_PRELOAD ${sqlcipher}/lib/libsqlcipher${stdenv.hostPlatform.extensions.sharedLibrary} \
+      --add-flags $out/lib/node_modules/deltachat-desktop
+
+    runHook postInstall
+  '';
+
+  desktopItems = lib.singleton (makeDesktopItem {
+    name = "deltachat";
+    exec = "deltachat %u";
+    icon = "deltachat";
+    desktopName = "Delta Chat";
+    genericName = "Delta Chat";
+    comment = meta.description;
+    categories = [ "Network" "InstantMessaging" "Chat" ];
+    startupWMClass = "DeltaChat";
+    mimeTypes = [
+      "x-scheme-handler/openpgp4fpr"
+      "x-scheme-handler/dcaccount"
+      "x-scheme-handler/dclogin"
+      "x-scheme-handler/mailto"
+    ];
+  });
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = deltachat-desktop;
+    };
+  };
+
+  meta = with lib; {
+    description = "Email-based instant messaging for Desktop";
+    homepage = "https://github.com/deltachat/deltachat-desktop";
+    changelog = "https://github.com/deltachat/deltachat-desktop/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.gpl3Plus;
+    mainProgram = "deltachat";
+    maintainers = with maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 095cf2073c6a..2a7f52326ecd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3583,11 +3583,6 @@ with pkgs;
 
   dell-command-configure = callPackage ../tools/system/dell-command-configure { };
 
-  deltachat-desktop = callPackage ../applications/networking/instant-messengers/deltachat-desktop {
-    electron = electron_30;
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
   deskew = callPackage ../applications/graphics/deskew { };
 
   detect-secrets = with python3Packages; toPythonApplication detect-secrets;
