From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] glslviewer: refactor remove impure binaries
Date: Sat, 15 Feb 2025 21:31:23 +0000
Message-ID: <382417.patch.3a1ab13cd51c@nixpkgs.nixlore.dev>
In-Reply-To: <382417@nixpkgs.nixlore.dev>
References: <382417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382417/commits/3a1ab13cd51c6038874a8f265484e77147e4ad9f
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glslviewer/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gl/glslviewer/package.nix b/pkgs/by-name/gl/glslviewer/package.nix
index 0f7e52074f3a..e0db33a20a9f 100644
--- a/pkgs/by-name/gl/glslviewer/package.nix
+++ b/pkgs/by-name/gl/glslviewer/package.nix
@@ -36,6 +36,12 @@ stdenv.mkDerivation rec {
     echo "" > ./deps/vera/deps/CMakeLists.txt
   '';
 
+  # These scripts are a bit hacky and depend on X11 tools
+  postInstall = ''
+    rm $out/bin/glslScreenSaver
+    rm $out/bin/glslThumbnailer
+  '';
+
   meta = with lib; {
     description = "Live GLSL coding renderer";
     homepage = "https://patriciogonzalezvivo.com/2015/glslViewer/";
