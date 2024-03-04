From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Move a couple build tools to nativeBuildInputs
Date: Mon, 04 Mar 2024 17:35:59 +0000
Message-ID: <293301.patch.f4338ceae9a6@nixpkgs.nixlore.dev>
In-Reply-To: <293301@nixpkgs.nixlore.dev>
References: <293301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293301/commits/f4338ceae9a69986153cce73d11787e4593b66fa
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/monado/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/monado/default.nix b/pkgs/applications/graphics/monado/default.nix
index 8066982acaff..1e1b0fc12e98 100644
--- a/pkgs/applications/graphics/monado/default.nix
+++ b/pkgs/applications/graphics/monado/default.nix
@@ -76,9 +76,12 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [
+    clang
     cmake
     doxygen
     glslang
+    gradle
+    ninja
     pkg-config
     python3
   ];
@@ -149,12 +152,9 @@ stdenv.mkDerivation {
   ];
 
   passthru.devTools = [
-    clang
     cmake-format
     git
-    gradle
     gradle-completion
-    ninja
   ];
 
   passthru.tests = {
