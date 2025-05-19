From: "Martin Wimpress" <martin@wimpress.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-vertical-canvas: 1.4.10 -> 1.5.2
Date: Mon, 19 May 2025 14:41:21 +0000
Message-ID: <408741.patch.d118ad08c369@nixpkgs.nixlore.dev>
In-Reply-To: <408741@nixpkgs.nixlore.dev>
References: <408741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408741/commits/d118ad08c369aa7ecaae8602b6285a25fce6b46a
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio/plugins/obs-vertical-canvas.nix  | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
index 41f1b34f6daf..4d509c654750 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "obs-vertical-canvas";
-  version = "1.4.10";
+  version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "Aitum";
     repo = "obs-vertical-canvas";
     rev = version;
-    sha256 = "sha256-0XfJ8q8n2ANO0oDtLZhZjRunZ5S1EouQ6Ak/pxEQYOQ=";
+    sha256 = "sha256-rwIhmrkj+jLjSOAmFqD/hZ9/BPL5npGehSdumBoWows=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -27,16 +27,15 @@ stdenv.mkDerivation rec {
     qtbase
   ];
 
-  cmakeFlags = [
-    "-DBUILD_OUT_OF_TREE=On"
-    ''-DCMAKE_CXX_FLAGS="-Wno-error=deprecated-declarations"''
-  ];
-
   dontWrapQtApps = true;
 
+  # Fix CMakeLists.txt to use new find_package syntax
+  preConfigure = ''
+    sed -i 's|find_qt(|find_package(Qt6 |' CMakeLists.txt
+  '';
+
   postInstall = ''
-    rm -rf $out/data
-    rm -rf $out/obs-plugins
+    rm -rf $out/data $out/obs-plugins
   '';
 
   meta = {
