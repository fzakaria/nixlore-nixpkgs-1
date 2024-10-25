From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/40] haskellPackages.vivid: drop obsolete overrides
Date: Fri, 25 Oct 2024 12:12:32 +0000
Message-ID: <351154.patch.001ff8665b8b@nixpkgs.nixlore.dev>
In-Reply-To: <351154@nixpkgs.nixlore.dev>
References: <351154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351154/commits/001ff8665b8b08dd8e3a681c624fd8495e8b6a4b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ab4df1defe7a..5a79e45bbf42 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2002,14 +2002,6 @@ self: super: {
   # Test suite fails, upstream not reachable for simple fix (not responsive on github)
   vivid-osc = dontCheck super.vivid-osc;
   vivid-supercollider = dontCheck super.vivid-supercollider;
-  vivid = overrideCabal (drv: assert drv.version == "0.5.2.0"; {
-    # 2024-10-18: Some library dependency must have stopped
-    # re-exporting 'void', so now it needs an extra import line.
-    # Fixed in 0.5.2.1.
-    postPatch = ''
-      sed -i '/) where/a import Control.Monad (void)' Vivid/GlobalState.hs
-    '';
-  }) super.vivid;
 
   # Test suite does not compile.
   feed = dontCheck super.feed;
