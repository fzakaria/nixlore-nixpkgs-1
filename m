From: =?utf-8?q?Boris_Pr=C3=BC=C3=9Fmann?= <docbobo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] via: add support for darwin
Date: Wed, 22 Jan 2025 17:32:10 +0000
Message-ID: <375885.patch.e33c930bb7ac@nixpkgs.nixlore.dev>
In-Reply-To: <375885@nixpkgs.nixlore.dev>
References: <375885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375885/commits/e33c930bb7ace8fb82817af4d6f71964036cfbac
X-GitHub-Login: docbobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/via/build-from-appimage.nix | 41 ++++++++++++++
 pkgs/by-name/vi/via/build-from-dmg.nix      | 35 ++++++++++++
 pkgs/by-name/vi/via/package.nix             | 59 ++++++++++-----------
 3 files changed, 103 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/vi/via/build-from-appimage.nix
 create mode 100644 pkgs/by-name/vi/via/build-from-dmg.nix

diff --git a/pkgs/by-name/vi/via/build-from-appimage.nix b/pkgs/by-name/vi/via/build-from-appimage.nix
new file mode 100644
index 000000000000..cfaafcbb8298
--- /dev/null
+++ b/pkgs/by-name/vi/via/build-from-appimage.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchurl,
+  pname,
+  version,
+  sha256,
+  metaCommon ? { },
+  appimageTools,
+}:
+
+let
+  src = fetchurl {
+    url = "https://github.com/the-via/releases/releases/download/v${version}/via-${version}-linux.AppImage";
+    name = "via-${version}-linux.AppImage";
+    inherit sha256;
+  };
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  profile = ''
+    # Skip prompt to add udev rule.
+    # On NixOS you can add this rule with `services.udev.packages = [ pkgs.via ];`.
+    export DISABLE_SUDO_PROMPT=1
+  '';
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/via-nativia.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/via-nativia.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+    cp -r ${appimageContents}/usr/share/icons $out/share
+
+    mkdir -p $out/etc/udev/rules.d
+    echo 'KERNEL=="hidraw*", SUBSYSTEM=="hidraw", MODE="0666", TAG+="uaccess", TAG+="udev-acl"' > $out/etc/udev/rules.d/92-viia.rules
+  '';
+
+  meta = metaCommon // {
+    platforms = with lib.platforms; linux;
+  };
+}
diff --git a/pkgs/by-name/vi/via/build-from-dmg.nix b/pkgs/by-name/vi/via/build-from-dmg.nix
new file mode 100644
index 000000000000..052acaddd191
--- /dev/null
+++ b/pkgs/by-name/vi/via/build-from-dmg.nix
@@ -0,0 +1,35 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchurl,
+  undmg,
+  pname,
+  version,
+  sha256,
+  metaCommon ? { },
+}:
+
+stdenvNoCC.mkDerivation {
+  inherit pname version;
+
+  src = fetchurl {
+    url = "https://github.com/the-via/releases/releases/download/v${version}/via-${version}-mac.dmg";
+    name = "via-${version}-darwin.dmg";
+    inherit sha256;
+  };
+
+  sourceRoot = "Via.app";
+
+  nativeBuildInputs = [ undmg ];
+
+  installPhase = ''
+    mkdir -p "$out/Applications/Via.app"
+    cp -R . "$out/Applications/Via.app"
+    mkdir "$out/bin"
+    ln -s "$out/Applications/Via.app/Contents/MacOS/Via" "$out/bin/via"
+  '';
+
+  meta = metaCommon // {
+    platforms = with lib.platforms; darwin;
+  };
+}
diff --git a/pkgs/by-name/vi/via/package.nix b/pkgs/by-name/vi/via/package.nix
index 32497ea01073..4b185a2574b8 100644
--- a/pkgs/by-name/vi/via/package.nix
+++ b/pkgs/by-name/vi/via/package.nix
@@ -1,44 +1,39 @@
 {
   lib,
-  fetchurl,
-  appimageTools,
+  callPackage,
+  stdenvNoCC,
 }:
-
 let
   pname = "via";
   version = "3.0.0";
-  src = fetchurl {
-    url = "https://github.com/the-via/releases/releases/download/v${version}/via-${version}-linux.AppImage";
-    name = "via-${version}-linux.AppImage";
-    sha256 = "sha256-+uTvmrqHK7L5VA/lUHCZZeRYPUrcVA+vjG7venxuHhs=";
-  };
-  appimageContents = appimageTools.extractType2 { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
-  profile = ''
-    # Skip prompt to add udev rule.
-    # On NixOS you can add this rule with `services.udev.packages = [ pkgs.via ];`.
-    export DISABLE_SUDO_PROMPT=1
-  '';
-
-  extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/via-nativia.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/via-nativia.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-    cp -r ${appimageContents}/usr/share/icons $out/share
-
-    mkdir -p $out/etc/udev/rules.d
-    echo 'KERNEL=="hidraw*", SUBSYSTEM=="hidraw", MODE="0666", TAG+="uaccess", TAG+="udev-acl"' > $out/etc/udev/rules.d/92-viia.rules
-  '';
-
-  meta = with lib; {
+  metaCommon = with lib; {
     description = "Yet another keyboard configurator";
     homepage = "https://caniusevia.com/";
     license = licenses.gpl3;
     maintainers = with maintainers; [ emilytrau ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
     mainProgram = "via";
   };
-}
+  x86_64-appimage = callPackage ./build-from-appimage.nix {
+    inherit pname version metaCommon;
+    sha256 = "sha256-+uTvmrqHK7L5VA/lUHCZZeRYPUrcVA+vjG7venxuHhs=";
+  };
+  darwin-dmg = callPackage ./build-from-dmg.nix {
+    inherit pname version metaCommon;
+    sha256 = "sha256-MPn4EVSo7pwM8Z9PsaPWyppEj3ZRIoRdseGQufWD0Ws=";
+  };
+in
+(if stdenvNoCC.hostPlatform.isDarwin then darwin-dmg else x86_64-appimage).overrideAttrs
+  (oldAttrs: {
+    passthru = (oldAttrs.passthru or { }) // {
+      inherit x86_64-appimage darwin-dmg;
+    };
+    meta = oldAttrs.meta // {
+      platforms = x86_64-appimage.meta.platforms ++ darwin-dmg.meta.platforms;
+      mainProgram = "via";
+    };
+  })
