From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] haskellPackages.deferred-folds: remove patch
Date: Sat, 08 Feb 2025 18:31:02 +0000
Message-ID: <380422.patch.50fdb67a4dd3@nixpkgs.nixlore.dev>
In-Reply-To: <380422@nixpkgs.nixlore.dev>
References: <380422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380422/commits/50fdb67a4dd39fe42401df8ab45a4669fd1862ce
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f0316eefb365..21cde3d13e6a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2677,12 +2677,6 @@ self: super: {
       }))
     ];
 
-  # Support tasty-quickcheck 0.11: https://github.com/nikita-volkov/deferred-folds/pull/8
-  deferred-folds = appendPatch (fetchpatch {
-    url = "https://github.com/nikita-volkov/deferred-folds/commit/27bd67d49f52d6826ea69c3a85e5297408266ad0.patch";
-    sha256 = "sha256-4LUoAIX0e4VZrka6nIrlccBHDMTbd1hGQCtRoJDAl74=";
-  }) super.deferred-folds;
-
   # Support tasty-quickcheck 0.11: https://github.com/Bodigrim/mod/pull/26
   mod = appendPatch (fetchpatch {
     url = "https://github.com/Bodigrim/mod/commit/30596fb9d85b69ec23ecb05ef9a7c91d67901cfd.patch";
