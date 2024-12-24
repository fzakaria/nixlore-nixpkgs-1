From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snyk: clean up x86_64-darwin workaround
Date: Tue, 24 Dec 2024 13:33:33 +0000
Message-ID: <367914.patch.4abeaced18e9@nixpkgs.nixlore.dev>
In-Reply-To: <367914@nixpkgs.nixlore.dev>
References: <367914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367914/commits/4abeaced18e9974607b16c4bea1b20812d6785a0
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no longer needed now that both darwin platforms default to the same SDK level
---
 pkgs/by-name/sn/snyk/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/sn/snyk/package.nix b/pkgs/by-name/sn/snyk/package.nix
index 72899b1198f3..4fb9d23972b2 100644
--- a/pkgs/by-name/sn/snyk/package.nix
+++ b/pkgs/by-name/sn/snyk/package.nix
@@ -29,12 +29,6 @@ buildNpmPackage {
       --replace-fail '"version": "1.0.0-monorepo"' '"version": "${version}"'
   '';
 
-  env.NIX_CFLAGS_COMPILE =
-    # Fix error: no member named 'aligned_alloc' in the global namespace
-    lib.optionalString (
-      stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64
-    ) "-D_LIBCPP_HAS_NO_LIBRARY_ALIGNED_ALLOCATION=1";
-
   nodejs = nodejs_20;
 
   npmBuildScript = "build:prod";
