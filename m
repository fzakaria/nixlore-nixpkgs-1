From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] haskell.packages.ghc96*.cabal-install: ignore unix bound
Date: Sun, 05 Jan 2025 01:30:53 +0000
Message-ID: <371032.patch.07e23f41cfd4@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/07e23f41cfd4e858e1ecd24c33a9b84b76935822
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We apply a patch for the issue this bound is trying to prevent, see also
ff6e6b99477511c9e30a9c61b37618b53139ebca.
---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 64eff372d304..b6d000ee6cb7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -71,6 +71,12 @@ self: super: {
             ++ lib.optionals (
               scope.unix == null
               && lib.elem self.ghc.version [
+                "9.6.1"
+                "9.6.2"
+                "9.6.3"
+                "9.6.4"
+                "9.6.5"
+                "9.6.6"
                 "9.8.1"
                 "9.8.2"
                 "9.8.3"
