From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] monado: upstream missing tooling in nativeBuildInputs
Date: Mon, 04 Mar 2024 17:35:57 +0000
Message-ID: <293301.patch.05d95de3413b@nixpkgs.nixlore.dev>
In-Reply-To: <293301@nixpkgs.nixlore.dev>
References: <293301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293301/commits/05d95de3413bd3c5890f5acf35c8667e37d34b57
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/monado/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/graphics/monado/default.nix b/pkgs/applications/graphics/monado/default.nix
index 68ebaa5f9dcd..7de0e5358cb7 100644
--- a/pkgs/applications/graphics/monado/default.nix
+++ b/pkgs/applications/graphics/monado/default.nix
@@ -2,10 +2,16 @@
 , stdenv
 , fetchFromGitLab
 , writeText
+, clang
 , cmake
+, cmake-format
 , cjson
 , doxygen
+, git
 , glslang
+, gradle
+, gradle-completion
+, ninja
 , pkg-config
 , python3
 , SDL2
@@ -70,9 +76,15 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [
+    clang
     cmake
+    cmake-format
     doxygen
+    git
     glslang
+    gradle
+    gradle-completion
+    ninja
     pkg-config
     python3
   ];
