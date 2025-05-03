From: "Nathan Regner" <nathanregner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mealie: install frontend dependencies with `--ignore-engines` until upstream supports Node.js 20+
Date: Sat, 03 May 2025 16:46:32 +0000
Message-ID: <403959.patch.2920c52a809e@nixpkgs.nixlore.dev>
In-Reply-To: <403959@nixpkgs.nixlore.dev>
References: <403959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403959/commits/2920c52a809e70aed211bea4e635917280330b98
X-GitHub-Login: nathanregner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to build/run just fine on the latest version
---
 pkgs/by-name/me/mealie/mealie-frontend.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/mealie/mealie-frontend.nix b/pkgs/by-name/me/mealie/mealie-frontend.nix
index 2947ffb2ab6c..5132f564e99a 100644
--- a/pkgs/by-name/me/mealie/mealie-frontend.nix
+++ b/pkgs/by-name/me/mealie/mealie-frontend.nix
@@ -29,7 +29,10 @@ stdenv.mkDerivation {
     export HOME=$(mktemp -d)
     yarn config --offline set yarn-offline-mirror "$yarnOfflineCache"
     fixup-yarn-lock yarn.lock
-    yarn install --frozen-lockfile --offline --no-progress --non-interactive
+    # TODO: Remove --ignore-engines once upstream supports nodejs_20+
+    # https://github.com/mealie-recipes/mealie/issues/5400
+    # https://github.com/mealie-recipes/mealie/pull/5184
+    yarn install --frozen-lockfile --offline --no-progress --non-interactive --ignore-engines
     patchShebangs node_modules/
 
     runHook postConfigure
@@ -55,7 +58,5 @@ stdenv.mkDerivation {
     description = "Frontend for Mealie";
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ litchipi ];
-    # Depends on nodejs_18 that has been removed.
-    broken = true;
   };
 }
