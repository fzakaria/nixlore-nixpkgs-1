From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishnet: hardcode strings and refactor meta
Date: Tue, 03 Jun 2025 17:10:57 +0000
Message-ID: <413658.patch.4febc8fce709@nixpkgs.nixlore.dev>
In-Reply-To: <413658@nixpkgs.nixlore.dev>
References: <413658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413658/commits/4febc8fce709ce76b21a6f09f728ab1d633dac5b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fishnet/package.nix | 12 ++++++------
 pkgs/by-name/fi/fishnet/update.bash |  8 ++++----
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fi/fishnet/package.nix b/pkgs/by-name/fi/fishnet/package.nix
index dc36b15d8e4a..f850fd528fe3 100644
--- a/pkgs/by-name/fi/fishnet/package.nix
+++ b/pkgs/by-name/fi/fishnet/package.nix
@@ -51,12 +51,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     versionCheckHook
   ];
   doInstallCheck = true;
-  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
+  versionCheckProgram = "${placeholder "out"}/bin/fishnet";
   versionCheckProgramArg = "--version";
 
   passthru = {
     updateScript = lib.getExe (writeShellApplication {
-      name = "update-${finalAttrs.pname}";
+      name = "update-fishnet";
 
       runtimeInputs = [
         curl
@@ -68,7 +68,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       runtimeEnv = {
         PNAME = finalAttrs.pname;
         PKG_FILE = builtins.toString ./package.nix;
-        GITHUB_REPOSITORY = "${finalAttrs.src.owner}/${finalAttrs.src.repo}";
+        GITHUB_REPOSITORY = "lichess-org/fishnet";
         NNUE_BIG_FILE = nnueBigFile;
         NNUE_BIG_HASH = nnueBigHash;
         NNUE_SMALL_FILE = nnueSmallFile;
@@ -79,11 +79,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     });
   };
 
-  meta = with lib; {
+  meta = {
     description = "Distributed Stockfish analysis for lichess.org";
     homepage = "https://github.com/lichess-org/fishnet";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
       tu-maurice
       thibaultd
     ];
diff --git a/pkgs/by-name/fi/fishnet/update.bash b/pkgs/by-name/fi/fishnet/update.bash
index 6e40cba6bfec..b00dc5c8050b 100644
--- a/pkgs/by-name/fi/fishnet/update.bash
+++ b/pkgs/by-name/fi/fishnet/update.bash
@@ -1,9 +1,9 @@
 new_version="$(
-    curl --fail --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/$GITHUB_REPOSITORY/releases/latest" |
+    curl --fail --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/lichess-org/fishnet/releases/latest" |
         jq '.tag_name | ltrimstr("v")' --raw-output
 )"
 stockfish_revision="$(
-    curl --fail --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/$GITHUB_REPOSITORY/contents/Stockfish?ref=v$new_version" |
+    curl --fail --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/lichess-org/fishnet/contents/Stockfish?ref=v$new_version" |
         jq .sha --raw-output
 )"
 stockfish_header="$(
@@ -37,7 +37,7 @@ pkg_body="${pkg_body//"$NNUE_SMALL_HASH"/"$new_nnue_small_hash"}"
 echo "$pkg_body" >"$PKG_FILE"
 
 # Update version, src
-update-source-version "$PNAME" "$new_version" --ignore-same-version --print-changes
+update-source-version "fishnet" "$new_version" --ignore-same-version --print-changes
 
 # Update cargoHash
-nix-update --version=skip "$PNAME"
+nix-update --version=skip "fishnet"
