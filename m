From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] haskell.packages.ghc94.ormolu: use 0.7.2.0 to match ghc-lib 9.6.*
Date: Mon, 14 Apr 2025 20:45:57 +0000
Message-ID: <398668.patch.652e95078aea@nixpkgs.nixlore.dev>
In-Reply-To: <398668@nixpkgs.nixlore.dev>
References: <398668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398668/commits/652e95078aea60c6be24ea88d08778046e46c455
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index ceea7e2b64b4..83d8934728cf 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -134,7 +134,7 @@ in
       lib.mapAttrs (_: pkg: doDistribute (pkg.overrideScope hls_overlay)) {
         haskell-language-server = allowInconsistentDependencies super.haskell-language-server;
         fourmolu = doJailbreak self.fourmolu_0_14_0_0; # ansi-terminal, Diff
-        ormolu = super.ormolu;
+        ormolu = doJailbreak self.ormolu_0_7_2_0; # ansi-terminal
         hlint = super.hlint;
         stylish-haskell = super.stylish-haskell;
       }
