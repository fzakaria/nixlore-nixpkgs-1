From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bluespec: Support `x86_64-darwin` and `aarch64-linux`
Date: Wed, 19 Mar 2025 17:44:09 +0000
Message-ID: <391335.patch.814aeb0e32d2@nixpkgs.nixlore.dev>
In-Reply-To: <391335@nixpkgs.nixlore.dev>
References: <391335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391335/commits/814aeb0e32d29631ab157d37be8548b5586fa5ad
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluespec/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bl/bluespec/package.nix b/pkgs/by-name/bl/bluespec/package.nix
index 26d6b10f9cb4..8a617c992502 100644
--- a/pkgs/by-name/bl/bluespec/package.nix
+++ b/pkgs/by-name/bl/bluespec/package.nix
@@ -172,12 +172,10 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/B-Lang-org/bsc";
     license = lib.licenses.bsd3;
     platforms = [
+      "aarch64-linux"
       "x86_64-linux"
-      "aarch64-darwin"
-    ];
+    ] ++ lib.platforms.darwin;
     mainProgram = "bsc";
-    # darwin fails at https://github.com/B-Lang-org/bsc/pull/35#issuecomment-583731562
-    # aarch64 fails, as GHC fails with "ghc: could not execute: opt"
     maintainers = with lib.maintainers; [
       jcumming
       thoughtpolice
