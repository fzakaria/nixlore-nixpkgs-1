From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] haskellPackages.postgresql-libpq: build against libpq only
Date: Sat, 08 Feb 2025 18:31:01 +0000
Message-ID: <380422.patch.a6d26dfa2c6e@nixpkgs.nixlore.dev>
In-Reply-To: <380422@nixpkgs.nixlore.dev>
References: <380422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380422/commits/a6d26dfa2c6e53c14f16cbfbd0559c40037d9bc7
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We recently introduced a libpq package to reduce the number of
dependencies for the server packages. Thus use that more lightweight
libpq package.
---
 pkgs/development/haskell-modules/configuration-nix.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index f1de609ccb1d..12925416a96b 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1479,11 +1479,11 @@ self: super: builtins.intersectAttrs super {
 
   postgresql-libpq-configure = overrideCabal
     (drv: {
-      librarySystemDepends = (drv.librarySystemDepends or [ ]) ++ [ pkgs.postgresql ];
+      librarySystemDepends = (drv.librarySystemDepends or [ ]) ++ [ pkgs.libpq ];
     })
     super.postgresql-libpq-configure;
 
-  postgresql-libpq-pkgconfig = addPkgconfigDepend pkgs.postgresql super.postgresql-libpq-pkgconfig;
+  postgresql-libpq-pkgconfig = addPkgconfigDepend pkgs.libpq super.postgresql-libpq-pkgconfig;
 
   # Test failure is related to a GHC implementation detail of primitives and doesn't
   # cause actual problems in dependent packages, see https://github.com/lehins/pvar/issues/4
