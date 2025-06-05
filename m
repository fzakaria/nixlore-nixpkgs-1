From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/ya/yamlfmt/package.nix
Date: Thu, 05 Jun 2025 05:05:00 +0000
Message-ID: <414143.patch.a946db037c53@nixpkgs.nixlore.dev>
In-Reply-To: <414143@nixpkgs.nixlore.dev>
References: <414143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414143/commits/a946db037c53ef5fec79958e34980ba346a5ada6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yamlfmt/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yamlfmt/package.nix b/pkgs/by-name/ya/yamlfmt/package.nix
index 37f4a6cf830c..4667bfcc7aa9 100644
--- a/pkgs/by-name/ya/yamlfmt/package.nix
+++ b/pkgs/by-name/ya/yamlfmt/package.nix
@@ -26,7 +26,9 @@ buildGoModule (finalAttrs: {
     "-X=main.commit=${finalAttrs.src.rev}"
   ];
 
-  checkFlags = [ "-run=!S/TestNodeRoundtrip" ]; # OOPS: 46 passed, 1 FAILED
+  # Test failure in vendored yaml package, see:
+  # https://github.com/google/yamlfmt/issues/256
+  checkFlags = [ "-run=!S/TestNodeRoundtrip" ];
 
   passthru.tests.version = testers.testVersion {
     package = yamlfmt;
