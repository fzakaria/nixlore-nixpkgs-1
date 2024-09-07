From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] aws-c-common: 0.9.27 -> 0.10.3
Date: Sat, 07 Sep 2024 19:57:49 +0000
Message-ID: <340368.patch.c114f3df83c2@nixpkgs.nixlore.dev>
In-Reply-To: <340368@nixpkgs.nixlore.dev>
References: <340368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340368/commits/c114f3df83c20c0d51fb87c15ba658bea8c3107b
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://www.github.com/awslabs/aws-c-common/compare/v0.9.27...v0.10.3
---
 pkgs/by-name/aw/aws-c-common/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/aw/aws-c-common/package.nix b/pkgs/by-name/aw/aws-c-common/package.nix
index 8166497efa50..e7acedac2c5a 100644
--- a/pkgs/by-name/aw/aws-c-common/package.nix
+++ b/pkgs/by-name/aw/aws-c-common/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "aws-c-common";
-  version = "0.9.27";
+  version = "0.10.3";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-VbF+R2LB5M2luOoQ/HsAOqk/ujHSW4QJC0OTzNnu9PM=";
+    hash = "sha256-sA6CsLLHh4Ce/+ffl4OhisMSgdrD+EmXvTNGSq7/vvk=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -32,8 +32,6 @@ stdenv.mkDerivation rec {
   preCheck = let
     ignoreTests = [
       "promise_test_multiple_waiters"
-    ] ++ lib.optionals stdenv.hostPlatform.isMusl [
-      "sba_metrics" # https://github.com/awslabs/aws-c-common/issues/839
     ];
   in ''
     cat <<EOW >CTestCustom.cmake
