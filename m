From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] haskellPackages.HaskellNet-SSL: drop upstreamed patch
Date: Mon, 27 Jan 2025 13:32:58 +0000
Message-ID: <377308.patch.5ace70a1ec02@nixpkgs.nixlore.dev>
In-Reply-To: <377308@nixpkgs.nixlore.dev>
References: <377308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377308/commits/5ace70a1ec02cbdb6216a0113978b4784024eb1e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bounds issues in dependency HaskellNet remain.
---
 pkgs/development/haskell-modules/configuration-common.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index cb15b8947502..c9d738b76fb1 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2978,13 +2978,6 @@ self: super: {
   # https://github.com/jonschoning/espial/issues/61
   espial = doJailbreak super.espial;
 
-  # https://github.com/dpwright/HaskellNet-SSL/pull/33 Use crypton-connection instead of connection
-  HaskellNet-SSL = appendPatch (pkgs.fetchpatch {
-    name = "HaskellNet-SSL-crypton-connection.patch";
-    url = "https://github.com/dpwright/HaskellNet-SSL/pull/34/commits/cab639143efb65acf96abb35ae6c48db8d37867c.patch";
-    hash = "sha256-hT4IZw70DxTw6iMofQHjPycz6IE6U76df72ftR2UB6Q=";
-  }) (super.HaskellNet-SSL.override { connection = self.crypton-connection; });
-
   # https://github.com/isovector/type-errors/issues/9
   type-errors = dontCheck super.type-errors;
 
