From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] haskell.packages.ghc96.hip: Add override to fix build
Date: Sat, 23 Dec 2023 11:11:04 +0000
Message-ID: <276275.patch.ad30222c9e58@nixpkgs.nixlore.dev>
In-Reply-To: <276275@nixpkgs.nixlore.dev>
References: <276275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276275/commits/ad30222c9e5813c3a99340b2798786429a7ad537
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index 5eecffa508bf..0da6adec38d4 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -196,4 +196,8 @@ self: super: {
   # for these sorts of situations even on 9.2 and 9.4).
   # https://gitlab.haskell.org/ghc/ghc/-/issues/23746#note_525318
   tls = if pkgs.stdenv.hostPlatform.isAarch64 then self.forceLlvmCodegenBackend super.tls else super.tls;
+
+  # 2023-12-23: It needs this to build under ghc-9.6.3.
+  #   A factor of 100 is insufficent, 200 seems seems to work.
+  hip = appendConfigureFlag "--ghc-options=-fsimpl-tick-factor=200" super.hip;
 }
