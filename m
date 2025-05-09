From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] tests.stdenv: remove `__attrsFailEvaluation`
Date: Fri, 09 May 2025 20:00:33 +0000
Message-ID: <405702.patch.b494b7ed4043@nixpkgs.nixlore.dev>
In-Reply-To: <405702@nixpkgs.nixlore.dev>
References: <405702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405702/commits/b494b7ed40435689165c70be2d24d7b10ab0ff24
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These attrs do not fail to Eval on Darwin anymore
---
 pkgs/test/stdenv/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
index e0f868b25519..c961d37f409d 100644
--- a/pkgs/test/stdenv/default.nix
+++ b/pkgs/test/stdenv/default.nix
@@ -220,9 +220,6 @@ let
 in
 
 {
-  # Disable on Darwin due to assumptions with __bootPackages
-  __attrsFailEvaluation = stdenv.hostPlatform.isDarwin;
-
   # tests for hooks in `stdenv.defaultNativeBuildInputs`
   hooks = lib.recurseIntoAttrs (
     import ./hooks.nix {
