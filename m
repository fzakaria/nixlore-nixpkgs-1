From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jitterentropy: 3.6.0 -> 3.6.2
Date: Thu, 27 Mar 2025 17:12:15 +0000
Message-ID: <393780.patch.70e870222667@nixpkgs.nixlore.dev>
In-Reply-To: <393780@nixpkgs.nixlore.dev>
References: <393780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393780/commits/70e87022266736cc579fce37369ba2d5bafbe3ed
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- Fix RCT re-initialization in jent_read_entropy_safe (thanks to Joshua Hill for pointing this out)
- simplify test code
- improve keyword portability

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/ji/jitterentropy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jitterentropy/package.nix b/pkgs/by-name/ji/jitterentropy/package.nix
index db1acb1728f9..c86203432849 100644
--- a/pkgs/by-name/ji/jitterentropy/package.nix
+++ b/pkgs/by-name/ji/jitterentropy/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "jitterentropy";
-  version = "3.6.0";
+  version = "3.6.2";
 
   src = fetchFromGitHub {
     owner = "smuellerDD";
     repo = "jitterentropy-library";
     rev = "v${version}";
-    hash = "sha256-CPvgc/W5Z2OfbP9Lp2tQevUQZr+xlh6q5r5Fp2WUHhg=";
+    hash = "sha256-A1Y+7CqzoQ6xoTwWU8gfq+dYJ+PiIpqtOOZSL0uVby4=";
   };
 
   nativeBuildInputs = [ cmake ];
