From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.taffybar: jailbreak
Date: Sat, 03 Feb 2024 05:16:34 +0000
Message-ID: <285955.patch.a442e822dba9@nixpkgs.nixlore.dev>
In-Reply-To: <285955@nixpkgs.nixlore.dev>
References: <285955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285955/commits/a442e822dba9c9f5ad8f9fdbca2068ded4a3b207
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a doJailbreak here in case a Hackage revision of taffybar.cabal
doesn't arrive in time for merging of the haskell-updates branch.
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a77943dbf8d5..7585b1c69cb4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2837,6 +2837,10 @@ self: super: {
   # Too strict bounds on base
   kewar = doJailbreak super.kewar;
 
+  # Too strict bounds on scotty
+  # https://github.com/taffybar/taffybar/pull/572
+  taffybar = doJailbreak super.taffybar;
+
   # Too strict bounds on mtl, servant and servant-client
   unleash-client-haskell = doJailbreak super.unleash-client-haskell;
 
