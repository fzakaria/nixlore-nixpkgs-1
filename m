From: "Masum Reza" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vesktop: 1.5.6 -> 1.5.7 (#415263)
Date: Mon, 09 Jun 2025 11:52:08 +0000
Message-ID: <415285.patch.4b5dabeb1ab5@nixpkgs.nixlore.dev>
In-Reply-To: <415285@nixpkgs.nixlore.dev>
References: <415285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415285/commits/4b5dabeb1ab5dbb2e464353b4f410552e9619cbb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Vencord/Vesktop/compare/v1.5.6...v1.5.7

Release: https://github.com/Vencord/Vesktop/releases/tag/v1.5.7
(cherry picked from commit de8f30ca6bf3a765558a16f9ae9be6c1c5eaf6a0)
---
 .../ve/vesktop/disable_update_checking.patch       | 14 +++++++-------
 pkgs/by-name/ve/vesktop/package.nix                |  6 +++---
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ve/vesktop/disable_update_checking.patch b/pkgs/by-name/ve/vesktop/disable_update_checking.patch
index a134dc0fd169..2fcc1fc24be7 100644
--- a/pkgs/by-name/ve/vesktop/disable_update_checking.patch
+++ b/pkgs/by-name/ve/vesktop/disable_update_checking.patch
@@ -1,12 +1,12 @@
 diff --git a/src/main/index.ts b/src/main/index.ts
-index 2e0d6f7..1108c0f 100644
+index 37fd471..d0a9e56 100644
 --- a/src/main/index.ts
 +++ b/src/main/index.ts
-@@ -20,7 +20,6 @@ import { isDeckGameMode } from "./utils/steamOS";
- if (IS_DEV) {
-     require("source-map-support").install();
- } else {
+@@ -18,7 +18,6 @@ import { Settings, State } from "./settings";
+ import { isDeckGameMode } from "./utils/steamOS";
+
+ if (!IS_DEV) {
 -    autoUpdater.checkForUpdatesAndNotify();
  }
- 
- // Make the Vencord files use our DATA_DIR
+
+ console.log("Vesktop v" + app.getVersion());
diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 48c57c269c81..de1b9f02c052 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -24,13 +24,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vesktop";
-  version = "1.5.6";
+  version = "1.5.7";
 
   src = fetchFromGitHub {
     owner = "Vencord";
     repo = "Vesktop";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-hY707k3kpfbDaRsLisVQFUeWgsxkYJ29GTdQtdeC0X4=";
+    hash = "sha256-2YVaDfvhmuUx2fVm9PuMPQ3Z5iu7IHJ7dgF52a1stoM=";
   };
 
   pnpmDeps = pnpm_10.fetchDeps {
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
       src
       patches
       ;
-    hash = "sha256-pL4pxIB+tF9Lv5eQdLilvg/T4knjzPqBMbTxoZ3RqbI=";
+    hash = "sha256-C05rDd5bcbR18O6ACgzS0pQdWzB99ulceOBpW+4Zbqw=";
   };
 
   nativeBuildInputs =
