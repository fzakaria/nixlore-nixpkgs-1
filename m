From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages.cabal-cargs: enable separate bin output
Date: Mon, 30 Jun 2025 11:34:52 +0000
Message-ID: <421219.patch.a0973571f6e7@nixpkgs.nixlore.dev>
In-Reply-To: <421219@nixpkgs.nixlore.dev>
References: <421219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421219/commits/a0973571f6e7412c9821288b9ba9ce83cf94af63
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 277fe49a3ff4..795b769677a2 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -158,6 +158,9 @@ builtins.intersectAttrs super {
 
   threadscope = enableSeparateBinOutput super.threadscope;
 
+  # Binary may be used separately for e.g. editor integrations
+  cabal-cargs = enableSeparateBinOutput super.cabal-cargs;
+
   # Use the default version of mysql to build this package (which is actually mariadb).
   # test phase requires networking
   mysql = dontCheck super.mysql;
