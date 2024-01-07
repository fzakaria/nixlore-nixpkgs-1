From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] haskellPackages: fix eval
Date: Sun, 07 Jan 2024 16:42:43 +0000
Message-ID: <279413.patch.e2d3798b2f64@nixpkgs.nixlore.dev>
In-Reply-To: <279413@nixpkgs.nixlore.dev>
References: <279413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279413/commits/e2d3798b2f64dc098634d16468429b439bb26365
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index afcf70bea240..bfe29aff9bca 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2571,10 +2571,6 @@ self: super: {
   ekg-core = assert super.ekg-core.version == "0.1.1.7"; doJailbreak super.ekg-core;
   hasura-ekg-core = doJailbreak super.hasura-ekg-core;
 
-  # tar-conduit-0.4.0 has a correctness bug that is fixed in 0.4.1:
-  # https://github.com/snoyberg/tar-conduit/issues/37
-  tar-conduit = assert super.tar-conduit.version == "0.4.0"; super.tar-conduit_0_4_1;
-
   # Test suite doesn't support hspec 2.8
   # https://github.com/zellige/hs-geojson/issues/29
   geojson = dontCheck super.geojson;
@@ -2914,9 +2910,4 @@ self: super: {
     #   repa-query, repa-scalar, repa-store, repa-stream
   ;
 
-  # 2024-01-15: needs safe >= 0.3.20
-  hoogle = super.hoogle.override {
-    safe = self.safe_0_3_20;
-  };
-
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
