From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] tomlplusplus: enable checks
Date: Sun, 01 Sep 2024 14:52:11 +0000
Message-ID: <338825.patch.40100a5851e4@nixpkgs.nixlore.dev>
In-Reply-To: <338825@nixpkgs.nixlore.dev>
References: <338825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338825/commits/40100a5851e4cdc4c0ab593a514a6505ab1e3308
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/development/libraries/tomlplusplus/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/tomlplusplus/default.nix b/pkgs/development/libraries/tomlplusplus/default.nix
index cd87b513df4d..529a9c349a49 100644
--- a/pkgs/development/libraries/tomlplusplus/default.nix
+++ b/pkgs/development/libraries/tomlplusplus/default.nix
@@ -1,6 +1,7 @@
 {
   cmake,
   fetchFromGitHub,
+  glibcLocales,
   lib,
   meson,
   ninja,
@@ -28,6 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  checkInputs = [
+    glibcLocales
+  ];
+
+  doCheck = true;
+  mesonFlags = [ "-Dbuild_tests=${lib.boolToString finalAttrs.doCheck}" ];
+
   passthru = {
     updateScript = nix-update-script { };
     tests.pkg-config = testers.hasPkgConfigModules {
