From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] haskell.compiler.ghc96: fix incorrect unlit path for cross compilers
Date: Fri, 19 Apr 2024 20:44:47 +0000
Message-ID: <305392.patch.e0c1b68988b9@nixpkgs.nixlore.dev>
In-Reply-To: <305392@nixpkgs.nixlore.dev>
References: <305392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305392/commits/e0c1b68988b9cdc85ae00146dd8d8099fd4f2a28
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hadrian started installing unlit with a targetPrefix (if applicable)
which wasn't the case with make before. Unfortunately, the logic to
generate the settings file wasn't updated, so GHC 9.6.* cross compilers
expect to find an unlit binary without a target prefix.

Upstream issue: https://gitlab.haskell.org/ghc/ghc/-/issues/23317
---
 pkgs/development/compilers/ghc/common-hadrian.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index efdf6865bea0..a2fddfc53764 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -617,6 +617,15 @@ stdenv.mkDerivation ({
       "Merge objects command" "${toolPath "ld${lib.optionalString useLdGold ".gold"}" installCC}" \
       "ar command" "${toolPath "ar" installCC}" \
       "ranlib command" "${toolPath "ranlib" installCC}"
+  ''
+  # Work around a GHC bug which causes unlit to be installed under a different
+  # name than is used in the settings file.
+  # https://gitlab.haskell.org/ghc/ghc/-/issues/23317
+  + lib.optionalString (lib.versionOlder version "9.8") ''
+    ghc-settings-edit "$settingsFile" \
+      "unlit command" "\$topdir/bin/${targetPrefix}unlit"
+  ''
+  + ''
 
     # Install the bash completion file.
     install -Dm 644 utils/completion/ghc.bash $out/share/bash-completion/completions/${targetPrefix}ghc
