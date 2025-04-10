From: "sorki" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmonad: fix xmonad --recompile when cross-compiled
Date: Thu, 10 Apr 2025 18:07:54 +0000
Message-ID: <397767.patch.d7f01b8b8943@nixpkgs.nixlore.dev>
In-Reply-To: <397767@nixpkgs.nixlore.dev>
References: <397767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397767/commits/d7f01b8b89432d936f1345a1b11d141dfc7e47f0
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by using `targetPrefix` in front of `ghc` binary.

The contents of the `bin` directory look like this
```shell
armv7l-unknown-linux-gnueabihf-ghc            armv7l-unknown-linux-gnueabihf-hp2ps
armv7l-unknown-linux-gnueabihf-ghc-9.6.6      armv7l-unknown-linux-gnueabihf-hp2ps-ghc-9.6.6
armv7l-unknown-linux-gnueabihf-ghci           armv7l-unknown-linux-gnueabihf-hsc2hs
armv7l-unknown-linux-gnueabihf-ghci-9.6.6     armv7l-unknown-linux-gnueabihf-hsc2hs-ghc-9.6.6
armv7l-unknown-linux-gnueabihf-ghc-pkg        hsc2hs-ghc-9.6.6
armv7l-unknown-linux-gnueabihf-ghc-pkg-9.6.6  xmonad
```
and before this patch XMONAD_GHC points to just `.../bin/ghc`.

This is also propagates `targetPrefix` via `ghcWithPackages.passthru` set, to make it
consistent with
 `(pkgs.haskellPackages.ghcWithPackages (ps: [])).passthru.targetPrefix`
which is equal to `pkgs.haskellPackages.ghc.passthru.targetPrefix`, but
missing when any package is added to the list.
---
 nixos/modules/services/x11/window-managers/xmonad.nix      | 2 +-
 pkgs/applications/window-managers/xmonad/wrapper.nix       | 2 +-
 pkgs/development/haskell-modules/with-packages-wrapper.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
index 43ca39451aa3..089c6b7efed0 100644
--- a/nixos/modules/services/x11/window-managers/xmonad.nix
+++ b/nixos/modules/services/x11/window-managers/xmonad.nix
@@ -50,7 +50,7 @@ let
           makeWrapper ${configured}/bin/xmonad $out/bin/xmonad \
         ''
         + optionalString cfg.enableConfiguredRecompile ''
-          --set XMONAD_GHC "${xmonadEnv}/bin/ghc" \
+          --set XMONAD_GHC "${xmonadEnv}/bin/${xmonadEnv.passthru.targetPrefix}ghc" \
         ''
         + ''
           --set XMONAD_XMESSAGE "${pkgs.xorg.xmessage}/bin/xmessage"
diff --git a/pkgs/applications/window-managers/xmonad/wrapper.nix b/pkgs/applications/window-managers/xmonad/wrapper.nix
index 5128f0698827..3805d523de91 100644
--- a/pkgs/applications/window-managers/xmonad/wrapper.nix
+++ b/pkgs/applications/window-managers/xmonad/wrapper.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
   buildCommand = ''
     install -D ${xmonadEnv}/share/man/man1/xmonad.1.gz $out/share/man/man1/xmonad.1.gz
     makeWrapper ${xmonadEnv}/bin/xmonad $out/bin/xmonad \
-      --set XMONAD_GHC "${xmonadEnv}/bin/ghc" \
+      --set XMONAD_GHC "${xmonadEnv}/bin/${xmonadEnv.passthru.targetPrefix}ghc" \
       --set XMONAD_XMESSAGE "${xmessage}/bin/xmessage"
   '';
 
diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index 020dc12651b0..aa6e29929f38 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -200,7 +200,7 @@ else
       + postBuild;
     preferLocalBuild = true;
     passthru = {
-      inherit (ghc) version meta;
+      inherit (ghc) version meta targetPrefix;
 
       # Inform users about backwards incompatibilities with <= 21.05
       override =
