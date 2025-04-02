From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-serve-ng: 1.0.0-unstable-2024-10-01 -> 1.0.0-unstable-2024-12-02
Date: Wed, 02 Apr 2025 11:11:40 +0000
Message-ID: <395451.patch.d5849aa5819b@nixpkgs.nixlore.dev>
In-Reply-To: <395451@nixpkgs.nixlore.dev>
References: <395451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395451/commits/d5849aa5819b25f7c996e285045b90522f130758
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-nix.nix     | 10 +---
 .../patches/nix-serve-ng-nix.2.24.patch       | 55 -------------------
 2 files changed, 3 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/development/haskell-modules/patches/nix-serve-ng-nix.2.24.patch

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index c7eac90854ab..fe6ec8ba0b4d 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -399,17 +399,13 @@ builtins.intersectAttrs super {
       src = pkgs.fetchFromGitHub {
         repo = "nix-serve-ng";
         owner = "aristanetworks";
-        rev = "578ad85b3096d99b25cae0a73c03df4e82f587c7";
-        hash = "sha256-2LPx4iRJonX4gtd3r73DBM/ZhN/hKu1lb/MHOav8c5s=";
+        rev = "6e8d82a451fccbaa4714da8f7a3db5907bdfa96d";
+        hash = "sha256-Ht5wD/n2I/tQWNgYIdmi3UQbm1FNwp9m9JmDjZEd6ng=";
       };
-      version = "1.0.0-unstable-2024-10-01";
+      version = "1.0.0-unstable-2024-12-02";
       #editedCabalFile = null;
       # Doesn't declare boost dependency
       pkg-configDepends = (old.pkg-configDepends or [ ]) ++ [ pkgs.boost.dev ];
-      patches = (old.patches or [ ]) ++ [
-        # Part of https://github.com/aristanetworks/nix-serve-ng/pull/40
-        ./patches/nix-serve-ng-nix.2.24.patch
-      ];
     }) super.nix-serve-ng).override
       {
         nix = pkgs.nixVersions.nix_2_24;
diff --git a/pkgs/development/haskell-modules/patches/nix-serve-ng-nix.2.24.patch b/pkgs/development/haskell-modules/patches/nix-serve-ng-nix.2.24.patch
deleted file mode 100644
index 4705d07eb3fa..000000000000
--- a/pkgs/development/haskell-modules/patches/nix-serve-ng-nix.2.24.patch
+++ /dev/null
@@ -1,55 +0,0 @@
-From 97cb18bee646a23bd08e3959d6544e703e0bb862 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
-Date: Tue, 26 Nov 2024 08:39:30 +0100
-Subject: [PATCH] fix build against nix 2.24
-
----
- cbits/nix.cpp      | 6 +++---
- nix-serve-ng.cabal | 2 +-
- 2 files changed, 4 insertions(+), 4 deletions(-)
-
-diff --git a/cbits/nix.cpp b/cbits/nix.cpp
-index 8872af1..6305001 100644
---- a/cbits/nix.cpp
-+++ b/cbits/nix.cpp
-@@ -1,6 +1,7 @@
- #include <cstddef>
- #include <cstdlib>
- #include <nix/store-api.hh>
-+#include <nix/shared.hh>
- #include <nix/log-store.hh>
- #include "nix.hh"
-
-@@ -14,8 +15,7 @@ static ref<Store> getStore()
-     static std::shared_ptr<Store> _store;
-
-     if (!_store) {
--        initLibStore();
--        loadConfFile();
-+        initLibStore(true);
-
-         _store = openStore();
-     }
-@@ -120,7 +120,7 @@ void queryPathInfo
-         output->deriver = emptyString;
-     };
-
--    copyString(validPathInfo->narHash.to_string(Base32, true), &output->narHash);
-+    copyString(validPathInfo->narHash.to_string(nix::HashFormat::Nix32, true), &output->narHash);
-
-     output->narSize = validPathInfo->narSize;
-
-diff --git a/nix-serve-ng.cabal b/nix-serve-ng.cabal
-index 9298f9a..8443b04 100644
---- a/nix-serve-ng.cabal
-+++ b/nix-serve-ng.cabal
-@@ -36,7 +36,7 @@ executable nix-serve
-     cxx-sources:      cbits/nix.cpp
-                     , cbits/nix.hh
-
--    cxx-options:      -std=c++17
-+    cxx-options:      -std=c++20
-
-     build-depends:    base < 5
-                     , base16 >= 1.0
-
