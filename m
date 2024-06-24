From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] duckstation: cosmetic hammering
Date: Mon, 24 Jun 2024 03:34:17 +0000
Message-ID: <322093.patch.cbde8688f73f@nixpkgs.nixlore.dev>
In-Reply-To: <322093@nixpkgs.nixlore.dev>
References: <322093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322093/commits/cbde8688f73f430ad86a5a72d646f80c16108739
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckstation/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
index 1f0eac6130fd..c11df329700e 100644
--- a/pkgs/by-name/du/duckstation/package.nix
+++ b/pkgs/by-name/du/duckstation/package.nix
@@ -60,12 +60,14 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ cubeb.passthru.backendLibs;
 
-  strictDeps = true;
-
   cmakeFlags = [
     (lib.cmakeBool "BUILD_TESTS" true)
   ];
 
+  strictDeps = true;
+
+  doInstallCheck = true;
+
   postPatch = ''
     gitHash=$(cat .nixpkgs-auxfiles/git_hash) \
     gitBranch=$(cat .nixpkgs-auxfiles/git_branch) \
@@ -74,8 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
       substituteAllInPlace src/scmversion/gen_scmversion.sh
   '';
 
-  doInstallCheck = true;
-
   installCheckPhase = ''
     runHook preCheck
 
