From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chromium: remove `--ozone-platform-hint` patch
Date: Sat, 04 May 2024 20:35:27 +0000
Message-ID: <309106.patch.42baafa2c9b0@nixpkgs.nixlore.dev>
In-Reply-To: <309106@nixpkgs.nixlore.dev>
References: <309106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309106/commits/42baafa2c9b0953f843224ebbfd4be5507775992
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ungoogled-chromium, the only remaining consumer of this patch (due to
the version range), caught up with chromium.

Meaning this patch is no longer needed.

Ref: 85dfe83a86658f3fba80c050a774195f08fb378d
(cherry picked from commit 6a7a561360b5593e70a8f8ab72393b13fb83dc8a)
---
 .../applications/networking/browsers/chromium/common.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index b93163e0fc9c..c4133c8d169e 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -248,15 +248,6 @@ let
       # Partial revert of https://github.com/chromium/chromium/commit/3687976b0c6d36cf4157419a24a39f6770098d61
       # allowing us to use our rustc and our clang.
       ./patches/chromium-121-rust.patch
-    ] ++ lib.optionals (chromiumVersionAtLeast "124" && !chromiumVersionAtLeast "124.0.6367.118") [
-      # M124 < 124.0.6367.118 shipped with broken --ozone-platform-hint flag handling, which we rely on
-      # for our NIXOS_OZONE_WL (wayland) environment variable.
-      # See <https://issues.chromium.org/issues/329678163>.
-      # This is the commit for the fix that landed in M125, which applies clean on M124.
-      (githubPatch {
-        commit = "c7f4c58f896a651eba80ad805ebdb49d19ebdbd4";
-        hash = "sha256-6nYWT2zN+j73xAIXLdGYT2eC71vGnGfiLCB0OwT0CAI=";
-      })
     ];
 
     postPatch = ''
