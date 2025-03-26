From: "Anish Bhobe" <anish.bhobe@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imgui: Add Docking feature.
Date: Wed, 26 Mar 2025 07:50:17 +0000
Message-ID: <393321.patch.51cf54bdbd9c@nixpkgs.nixlore.dev>
In-Reply-To: <393321@nixpkgs.nixlore.dev>
References: <393321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393321/commits/51cf54bdbd9c1a0a2f833cced82451df0d9c25bd
X-GitHub-Login: zombietype
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Branch: https://github.com/ocornut/imgui/tree/docking
Wiki: https://github.com/ocornut/imgui/wiki/Docking
---
 pkgs/development/libraries/imgui/default.nix | 32 ++++++++++++++------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/imgui/default.nix b/pkgs/development/libraries/imgui/default.nix
index 8619f3db1261..a59075a3a6dd 100644
--- a/pkgs/development/libraries/imgui/default.nix
+++ b/pkgs/development/libraries/imgui/default.nix
@@ -41,6 +41,7 @@
   IMGUI_FREETYPE ? false,
   IMGUI_FREETYPE_LUNASVG ? false,
   IMGUI_USE_WCHAR32 ? false,
+  IMGUI_EXPERIMENTAL_DOCKING ? false,
 }@args:
 
 let
@@ -54,8 +55,8 @@ let
       })
     ];
   };
-in
 
+in
 stdenv.mkDerivation rec {
   pname = "imgui";
   version = "1.91.4";
@@ -66,12 +67,25 @@ stdenv.mkDerivation rec {
     "lib"
   ];
 
-  src = fetchFromGitHub {
-    owner = "ocornut";
-    repo = "imgui";
-    tag = "v${version}";
-    hash = "sha256-6j4keBOAzbBDsV0+R4zTNlsltxz2dJDGI43UIrHXDNM=";
-  };
+  src =
+    let
+      source =
+        if !IMGUI_EXPERIMENTAL_DOCKING then
+          {
+            owner = "ocornut";
+            repo = "imgui";
+            tag = "v${version}";
+            hash = "sha256-6j4keBOAzbBDsV0+R4zTNlsltxz2dJDGI43UIrHXDNM=";
+          }
+        else
+          {
+            owner = "ocornut";
+            repo = "imgui";
+            tag = "v${version}-docking";
+            hash = "sha256-b0ZXuSXV8U8eBU6WE6blxUvS6xaIgEt9Svob+Kow0g8=";
+          };
+    in
+    fetchFromGitHub source;
 
   cmakeRules = "${vcpkgSource}/ports/imgui";
   postPatch = ''
@@ -140,9 +154,7 @@ stdenv.mkDerivation rec {
     description = "Bloat-free Graphical User interface for C++ with minimal dependencies";
     homepage = "https://github.com/ocornut/imgui";
     license = lib.licenses.mit; # vcpkg licensed as MIT too
-    maintainers = with lib.maintainers; [
-      SomeoneSerge
-    ];
+    maintainers = with lib.maintainers; [ SomeoneSerge ];
     platforms = lib.platforms.all;
   };
 }
