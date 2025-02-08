From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pkgsStatic.haskellPackages.postgrest: fix build
Date: Sat, 08 Feb 2025 18:31:06 +0000
Message-ID: <380422.patch.d7a91cc04c54@nixpkgs.nixlore.dev>
In-Reply-To: <380422@nixpkgs.nixlore.dev>
References: <380422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380422/commits/d7a91cc04c54f6712ba3bf191a398d178533b681
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 12925416a96b..95699a5e4c30 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1483,7 +1483,15 @@ self: super: builtins.intersectAttrs super {
     })
     super.postgresql-libpq-configure;
 
-  postgresql-libpq-pkgconfig = addPkgconfigDepend pkgs.libpq super.postgresql-libpq-pkgconfig;
+  postgresql-libpq-pkgconfig = addPkgconfigDepend
+    # Building postgresql-libpq with PG17 in pkgsStatic works fine, but downstream can't link against it with:
+    # > /nix/store/7ir63m9sbqzflf3yfynn45i109w6a5iz-x86_64-unknown-linux-musl-binutils-2.43.1/bin/x86_64-unknown-linux-musl-ld:
+    #   /nix/store/vj7fwxbyvs15zrjbb9vafxbwmc05hl70-postgresql-static-x86_64-unknown-linux-musl-17.2-dev/lib/libpq.a(fe-connect.o):
+    #   in function `PQsetClientEncoding':
+    # > (.text.PQsetClientEncoding+0xdf): undefined reference to `pg_encoding_to_char'
+    # Falling back to v16 to work around it.
+    (if pkgs.stdenv.hostPlatform.isStatic then pkgs.postgresql_16 else pkgs.libpq)
+    super.postgresql-libpq-pkgconfig;
 
   # Test failure is related to a GHC implementation detail of primitives and doesn't
   # cause actual problems in dependent packages, see https://github.com/lehins/pvar/issues/4
