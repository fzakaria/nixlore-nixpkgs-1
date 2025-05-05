From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/54] haskellPackages.jsaddle-warp: fix installPhase
Date: Mon, 05 May 2025 12:40:48 +0000
Message-ID: <404362.patch.4ed9e5c9957c@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362/commits/4ed9e5c9957cf07a1e299c6eda4d194dfadbd43a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix           | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d26887ab4842..ea2b84fd6c57 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1583,7 +1583,15 @@ self: super:
   ];
 
   # Tests disabled because they assume to run in the whole jsaddle repo and not the hackage tarball of jsaddle-warp.
-  jsaddle-warp = dontCheck super.jsaddle-warp;
+  jsaddle-warp =
+    appendPatch
+      # https://github.com/ghcjs/jsaddle/pull/158
+      (fetchpatch {
+        url = "https://github.com/ghcjs/jsaddle/commit/3a5648dd2e326c589170b58af711c72ab2a10a84.patch";
+        relative = "jsaddle-warp";
+        sha256 = "sha256-Eqm/oFRvQsAWtmd/Q1m25lOlcYB+j4bJ27t43CzZpHo=";
+      })
+      (dontCheck super.jsaddle-warp);
 
   # https://github.com/ghcjs/jsaddle/issues/151
   jsaddle-webkit2gtk =
