From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncmpcpp: 0.10 -> 0.10.1
Date: Mon, 17 Feb 2025 20:43:50 +0000
Message-ID: <382923.patch.e14bb1d9ffd4@nixpkgs.nixlore.dev>
In-Reply-To: <382923@nixpkgs.nixlore.dev>
References: <382923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382923/commits/e14bb1d9ffd4e2d5a5e9cda5e7f204228f08b378
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ncmpcpp/ncmpcpp/blob/master/CHANGELOG.md
Diff: https://github.com/ncmpcpp/ncmpcpp/compare/0.10...0.10.1

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
---
 pkgs/by-name/nc/ncmpcpp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nc/ncmpcpp/package.nix b/pkgs/by-name/nc/ncmpcpp/package.nix
index b42875b9c04f..c1d7673f6884 100644
--- a/pkgs/by-name/nc/ncmpcpp/package.nix
+++ b/pkgs/by-name/nc/ncmpcpp/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ncmpcpp";
-  version = "0.10";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "ncmpcpp";
     repo = "ncmpcpp";
     tag = version;
-    sha256 = "sha256-HRJQ+IOQ8xP1QkPlLI+VtDUWaI2m0Aw0fCDWHhgsOLY=";
+    hash = "sha256-w3deSy71SWWD2kZKREowZh3KMNCBfBJbrjM0vW4/GrI=";
   };
 
   enableParallelBuilding = true;
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
 
   preConfigure =
     ''
-      ./autogen.sh
+      autoreconf -fiv
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # std::result_of was removed in c++20 and unusable for clang16
