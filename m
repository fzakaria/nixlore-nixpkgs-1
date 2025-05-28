From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libadwaita: increase tests timeout to 300 seconds
Date: Wed, 28 May 2025 09:14:36 +0000
Message-ID: <411685.patch.c51600518c16@nixpkgs.nixlore.dev>
In-Reply-To: <411685@nixpkgs.nixlore.dev>
References: <411685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411685/commits/c51600518c1635803d0c38b307a8807019af3d6e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `libadwaita:doc / Validate docs` test fails on VF2 because of 30 seconds timeout.

(cherry picked from commit 84794e6b39982ce300d91419753414cbcefa78fd)
---
 pkgs/by-name/li/libadwaita/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libadwaita/package.nix b/pkgs/by-name/li/libadwaita/package.nix
index 3a224ecaa0e1..f1d24e5db256 100644
--- a/pkgs/by-name/li/libadwaita/package.nix
+++ b/pkgs/by-name/li/libadwaita/package.nix
@@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
       "HOME=$TMPDIR"
     )
     env "''${testEnvironment[@]}" ${lib.optionalString (!stdenv.hostPlatform.isDarwin) "xvfb-run"} \
-      meson test --print-errorlogs
+      meson test --timeout-multiplier 10 --print-errorlogs
 
     runHook postCheck
   '';
