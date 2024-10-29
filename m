From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/35] haskellPackages.network: remove code for macOS < 11
Date: Tue, 29 Oct 2024 15:25:40 +0000
Message-ID: <352129.patch.995962f25af4@nixpkgs.nixlore.dev>
In-Reply-To: <352129@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129/commits/995962f25af49863609f92249668da1f1b840ac5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2573d499bd7cfb3d1d1f52e20c5b8bf49eb5f7d8.
---
 pkgs/development/haskell-modules/configuration-darwin.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 844e38f9e4fa..846051126dd6 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -306,13 +306,6 @@ self: super: ({
     __darwinAllowLocalNetworking = true;
   });
 
-  # network requires `IP_RECVTOS`, which was added in 10.15.
-  network =
-    if lib.versionOlder (lib.getVersion pkgs.apple-sdk) "10.15" then
-      addBuildDepend pkgs.apple-sdk_10_15 super.network
-    else
-      super.network;
-
   foldl = overrideCabal (drv: {
     postPatch = ''
       # This comment has been inserted, so the derivation hash changes, forcing
