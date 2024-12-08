From: "Joseph Warren" <hungryjoe.warren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Fix opencascade-hs
Date: Sun, 08 Dec 2024 02:19:58 +0000
Message-ID: <363022.patch.d46187b03904@nixpkgs.nixlore.dev>
In-Reply-To: <363022@nixpkgs.nixlore.dev>
References: <363022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363022/commits/d46187b039044a2e130bc316c0cc4404b77333b5
X-GitHub-Login: joe-warren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of [this PR](https://github.com/NixOS/cabal2nix/pull/630)
opencascade-hs does not require the dependency on opencascade-occt to be manually specified.

It does however still require the include path to be defined.
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e1d497a992e9..d235458563e6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3066,4 +3066,8 @@ self: super: {
      '';
   }) super.quickcheck-state-machine;
 
+  # opencascade-hs requires the include path configuring relative to opencascade-occt
+  opencascade-hs = let occt = pkgs.opencascade-occt;
+    in appendConfigureFlag "--extra-include-dirs=${occt}/include/opencascade" super.opencascade-hs;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
