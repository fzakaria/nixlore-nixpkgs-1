From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpra-html5: init at v17
Date: Sun, 23 Feb 2025 14:59:46 +0000
Message-ID: <384529.patch.23feadf51545@nixpkgs.nixlore.dev>
In-Reply-To: <384529@nixpkgs.nixlore.dev>
References: <384529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384529/commits/23feadf51545d83e19a585de6c7738ab5b0011d2
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add as an optional dependency of xpra, enabled by default.

Closes #384368
---
 pkgs/by-name/xp/xpra-html5/package.nix | 38 ++++++++++++++++++++++++++
 pkgs/tools/X11/xpra/default.nix        | 24 ++++++++++------
 2 files changed, 53 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/xp/xpra-html5/package.nix

diff --git a/pkgs/by-name/xp/xpra-html5/package.nix b/pkgs/by-name/xp/xpra-html5/package.nix
new file mode 100644
index 000000000000..0b500173ad05
--- /dev/null
+++ b/pkgs/by-name/xp/xpra-html5/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  python3,
+  uglify-js,
+}:
+let
+  version = "17";
+in
+stdenvNoCC.mkDerivation {
+  name = "xpra-html5";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "Xpra-org";
+    repo = "xpra-html5";
+    rev = "v${version}";
+    hash = "sha256-SwP7NazsiUyDD4LUziCwN0X9GTQVq0lYM2jXqNaXLEA=";
+  };
+  buildInputs = [
+    python3
+    uglify-js
+  ];
+  installPhase = "python $src/setup.py install $out /share/xpra/www /share/xpra/www";
+
+  meta = with lib; {
+    homepage = "https://xpra.org/";
+    downloadPage = "https://xpra.org/src/";
+    description = "HTML5 client for Xpra";
+    changelog = "https://github.com/Xpra-org/xpra-html5/releases/tag/v${version}";
+    platforms = platforms.linux;
+    license = licenses.mpl20;
+    maintainers = with maintainers; [
+      catern
+    ];
+  };
+}
diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
index bd43082ba12b..b45da19c23ae 100644
--- a/pkgs/tools/X11/xpra/default.nix
+++ b/pkgs/tools/X11/xpra/default.nix
@@ -41,6 +41,8 @@
   xorgserver,
   xxHash,
   clang,
+  withHtml ? true,
+  xpra-html5,
 }@args:
 
 let
@@ -240,16 +242,20 @@ buildPythonApplication rec {
       )
     '';
 
-  postInstall = ''
-    # append module paths to xorg.conf
-    cat ${xorgModulePaths} >> $out/etc/xpra/xorg.conf
-    cat ${xorgModulePaths} >> $out/etc/xpra/xorg-uinput.conf
+  postInstall =
+    ''
+      # append module paths to xorg.conf
+      cat ${xorgModulePaths} >> $out/etc/xpra/xorg.conf
+      cat ${xorgModulePaths} >> $out/etc/xpra/xorg-uinput.conf
 
-    # make application icon visible to desktop environemnts
-    icon_dir="$out/share/icons/hicolor/64x64/apps"
-    mkdir -p "$icon_dir"
-    ln -sr "$out/share/icons/xpra.png" "$icon_dir"
-  '';
+      # make application icon visible to desktop environemnts
+      icon_dir="$out/share/icons/hicolor/64x64/apps"
+      mkdir -p "$icon_dir"
+      ln -sr "$out/share/icons/xpra.png" "$icon_dir"
+    ''
+    + lib.optionalString withHtml ''
+      ln -s ${xpra-html5}/share/xpra/www $out/share/xpra/www;
+    '';
 
   doCheck = false;
 
