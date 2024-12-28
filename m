From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doxygen: 1.12.0 -> 1.13.0
Date: Sat, 28 Dec 2024 16:44:05 +0000
Message-ID: <368859.patch.5922ada38dd8@nixpkgs.nixlore.dev>
In-Reply-To: <368859@nixpkgs.nixlore.dev>
References: <368859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368859/commits/5922ada38dd89f2bd22b560120a251617d535b27
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/documentation/doxygen/default.nix     | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/tools/documentation/doxygen/default.nix b/pkgs/development/tools/documentation/doxygen/default.nix
index 92a81056f32d..66ccab402e2f 100644
--- a/pkgs/development/tools/documentation/doxygen/default.nix
+++ b/pkgs/development/tools/documentation/doxygen/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   cmake,
   fetchFromGitHub,
-  fetchpatch,
   python3,
   flex,
   bison,
@@ -16,25 +15,15 @@
 
 stdenv.mkDerivation rec {
   pname = "doxygen";
-  version = "1.12.0";
+  version = "1.13.0";
 
   src = fetchFromGitHub {
     owner = "doxygen";
     repo = "doxygen";
-    rev = "Release_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-4zSaM49TjOaZvrUChM4dNJLondCsQPSArOXZnTHS4yI=";
+    tag = "Release_${lib.replaceStrings [ "." ] [ "_" ] version}";
+    hash = "sha256-XKzH2nMByE0WE7WX4YYj2boq9+iwD7SyO5w9/4g9cGE=";
   };
 
-  patches = [
-    # fix clang-19 build. can drop on next update
-    # https://github.com/doxygen/doxygen/pull/11064
-    (fetchpatch {
-      name = "fix-clang-19-build.patch";
-      url = "https://github.com/doxygen/doxygen/commit/cff64a87dea7596fd506a85521d4df4616dc845f.patch";
-      hash = "sha256-TtkVfV9Ep8/+VGbTjP4NOP8K3p1+A78M+voAIQ+lzOk=";
-    })
-  ];
-
   # https://github.com/doxygen/doxygen/issues/10928#issuecomment-2179320509
   postPatch = ''
     substituteInPlace CMakeLists.txt \
