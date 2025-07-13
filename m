From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtabmap: 0.21.13 -> 0.22.1
Date: Sun, 13 Jul 2025 22:29:43 +0000
Message-ID: <424940.patch.2553f43c1912@nixpkgs.nixlore.dev>
In-Reply-To: <424940@nixpkgs.nixlore.dev>
References: <424940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424940/commits/2553f43c1912454dfd440de130e68f223616ce63
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/introlab/rtabmap/compare/0.21.13-noetic...0.22.1

Changelog: https://github.com/introlab/rtabmap/releases/tag/0.22.1
---
 pkgs/by-name/rt/rtabmap/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
index b30f319eeea8..a8ac06b59150 100644
--- a/pkgs/by-name/rt/rtabmap/package.nix
+++ b/pkgs/by-name/rt/rtabmap/package.nix
@@ -38,23 +38,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rtabmap";
-  version = "0.21.13";
+  version = "0.22.1";
 
   src = fetchFromGitHub {
     owner = "introlab";
     repo = "rtabmap";
-    tag = "${finalAttrs.version}-noetic";
-    hash = "sha256-W4yjHKb2BprPYkL8rLwLQcZDGgmMZ8279ntR+Eqj7R0=";
+    tag = finalAttrs.version;
+    hash = "sha256-6kDjIfUgyaqrsVAWO6k0h1qIDN/idMOJJxLpqMQ6DFY=";
   };
 
-  patches = [
-    (fetchpatch {
-      # Fix the ctor and dtor warning
-      url = "https://github.com/introlab/rtabmap/pull/1496/commits/84c59a452b40a26edf1ba7ec8798700a2f9c3959.patch";
-      hash = "sha256-kto02qcL2dW8Frt81GA+OCldPgCF5bAs/28w9amcf0o=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     libsForQt5.wrapQtAppsHook
