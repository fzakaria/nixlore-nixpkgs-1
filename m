From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages.libssh2-conduit: unbreak
Date: Thu, 10 Jul 2025 12:53:15 +0000
Message-ID: <424042.patch.d88cba942be7@nixpkgs.nixlore.dev>
In-Reply-To: <424042@nixpkgs.nixlore.dev>
References: <424042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424042/commits/d88cba942be7dca7cd86007717e0a2a1685718ff
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix       | 2 +-
 .../configuration-hackage2nix/transitive-broken.yaml            | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix           | 1 -
 3 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 473448614e57..a41bcabb6157 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3221,7 +3221,7 @@ with haskellLib;
 
   # 2025-07-10: Hackage release is outdated, https://github.com/portnov/libssh2-hs/issues/77
   libssh2 = overrideSrc {
-    version = "unstable-2025-04-03";
+    version = "0.2.0.9-unstable-2025-04-03";
     src =
       pkgs.fetchFromGitHub {
         owner = "portnov";
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 6c2b389503a2..0dfb9b57da24 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -2027,7 +2027,6 @@ dont-distribute-packages:
  - libraft
  - librarian
  - librato
- - libssh2-conduit
  - libxml-enumerator
  - lifted-base-tf
  - lightning-haskell
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index e3c844852fb4..03833bbcf889 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -414125,7 +414125,6 @@ self: {
       ];
       description = "Conduit wrappers for libssh2 FFI bindings (see libssh2 package)";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
