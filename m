From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cowsay: 3.7.0 -> 3.8.1
Date: Tue, 13 Aug 2024 19:28:20 +0000
Message-ID: <334458.patch.960ba4dcf909@nixpkgs.nixlore.dev>
In-Reply-To: <334458@nixpkgs.nixlore.dev>
References: <334458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334458/commits/960ba4dcf90966c628aeb769da301110cd3830f8
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cowsay-org/cowsay/releases/tag/v3.8.1
https://github.com/cowsay-org/cowsay/compare/v3.7.0...v3.8.1
---
 pkgs/tools/misc/cowsay/default.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/misc/cowsay/default.nix b/pkgs/tools/misc/cowsay/default.nix
index 38a7c3f39867..5888e439a589 100644
--- a/pkgs/tools/misc/cowsay/default.nix
+++ b/pkgs/tools/misc/cowsay/default.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, perl, fetchFromGitHub, fetchpatch, makeWrapper, nix-update-script, testers }:
+{ lib, stdenv, perl, fetchFromGitHub, makeWrapper, nix-update-script, testers }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cowsay";
-  version = "3.7.0";
+  version = "3.8.1";
 
   outputs = [ "out" "man" ];
 
@@ -10,18 +10,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "cowsay-org";
     repo = "cowsay";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-t1grmCPQhRgwS64RjEwkK61F2qxxMBKuv0/DzBTnL3s=";
+    hash = "sha256-4y+k1CzgTFq48g9gCzPTHdQFf3zgGTBm6tZTEXb7uTU=";
   };
 
-  patches = [
-    # Install cowthink as a symlink, not a copy
-    # See https://github.com/cowsay-org/cowsay/pull/18
-    (fetchpatch {
-      url = "https://github.com/cowsay-org/cowsay/commit/9e129fa0933cf1837672c97f5ae5ad4a1a10ec11.patch";
-      hash = "sha256-zAYEUAM5MkyMONAl5BXj8hBHRalQVAOdpxgiM+Ewmlw=";
-    })
-  ];
-
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ perl ];
 
