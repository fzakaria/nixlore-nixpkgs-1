From: =?utf-8?q?Berk_=C3=96zk=C3=BCt=C3=BCk?= <berk@ozkutuk.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] haskellPackages.migrant-{core,sqlite-simple,hdbc,postgresql-simple}: unbreak
Date: Sun, 01 Jun 2025 21:37:37 +0000
Message-ID: <413046.patch.ca0a68187bbc@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046/commits/ca0a68187bbc3aad6f58c1f6664df71d1486f2cf
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix   | 18 ++++++++++++++++++
 .../configuration-hackage2nix/broken.yaml      |  2 --
 .../transitive-broken.yaml                     |  2 --
 .../haskell-modules/hackage-packages.nix       |  6 ------
 4 files changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fefeafe86fa5..887815d3004f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -595,6 +595,24 @@ self: super:
       )
   );
 
+  # Overly strict bounds on postgresql-simple (< 0.7), tasty (< 1.5) and tasty-quickcheck (< 0.11)
+  # https://github.com/tdammers/migrant/pull/5
+  migrant-core = doJailbreak super.migrant-core;
+  migrant-sqlite-simple = doJailbreak super.migrant-sqlite-simple;
+  migrant-hdbc = doJailbreak super.migrant-hdbc;
+  migrant-postgresql-simple = lib.pipe super.migrant-postgresql-simple [
+    (overrideCabal {
+      preCheck = ''
+        postgresqlTestUserOptions="LOGIN SUPERUSER"
+      '';
+    })
+    (addTestToolDepends [
+      pkgs.postgresql
+      pkgs.postgresqlTestHook
+    ])
+    doJailbreak
+  ];
+
   # https://github.com/froozen/kademlia/issues/2
   kademlia = dontCheck super.kademlia;
 
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 7093d0f9787d..88d2dab9972f 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -3889,8 +3889,6 @@ broken-packages:
   - midisurface # failure in job https://hydra.nixos.org/build/233224559 at 2023-09-02
   - mig-swagger-ui # failure in job https://hydra.nixos.org/build/295095369 at 2025-04-22
   - mighttpd2 # failure in job https://hydra.nixos.org/build/233213125 at 2023-09-02
-  - migrant-core # failure in job https://hydra.nixos.org/build/295095347 at 2025-04-22
-  - migrant-postgresql-simple # failure in job https://hydra.nixos.org/build/233191795 at 2023-09-02
   - mikmod # failure in job https://hydra.nixos.org/build/233247364 at 2023-09-02
   - mikrokosmos # failure in job https://hydra.nixos.org/build/233232143 at 2023-09-02
   - miku # failure in job https://hydra.nixos.org/build/233212186 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 69f4c3852626..e50a2361a3db 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -2215,8 +2215,6 @@ dont-distribute-packages:
  - midimory
  - mig-server
  - mighttpd
- - migrant-hdbc
- - migrant-sqlite-simple
  - minecraft-data
  - minesweeper
  - minilight
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index af56a4cc2f7d..8c5ae8ce5f8a 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -445989,8 +445989,6 @@ self: {
       ];
       description = "Semi-automatic database schema migrations";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -446036,7 +446034,6 @@ self: {
       ];
       description = "Semi-automatic database schema migrations";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -446080,8 +446077,6 @@ self: {
       ];
       description = "Semi-automatic database schema migrations";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -446121,7 +446116,6 @@ self: {
       ];
       description = "Semi-automatic database schema migrations";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
