From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.stan: drop patch
Date: Sat, 01 Feb 2025 07:04:29 +0000
Message-ID: <378462.patch.15323a2013cd@nixpkgs.nixlore.dev>
In-Reply-To: <378462@nixpkgs.nixlore.dev>
References: <378462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378462/commits/15323a2013cdbe3ce5d3062c5a40aeda670e3d74
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d89a6ac0ca52..27ac14cdbceb 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2438,12 +2438,6 @@ self: super: {
     editedCabalFile = null;
   }) super.relude);
 
-  # Support hedgehog 1.5: https://github.com/kowainik/stan/pull/581
-  stan = appendPatch (fetchpatch {
-    url = "https://github.com/kowainik/stan/pull/581/commits/3429e419b26b56f86dbebbb657106a7da5182d20.patch";
-    sha256 = "sha256-CNWAuBryWMkd3yqDJ29OMZ+vXoiwprbyF2jNBD6qXIs=";
-  })  super.stan;
-
   # 2025-01-07: unreleased upstream supports hedgehog 1.5 but drifted quite a bit from hackage revisions so hard to patch
   hw-hspec-hedgehog = doJailbreak super.hw-hspec-hedgehog;
 
