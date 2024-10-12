From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] eslint_d: Add passthru.tests.version
Date: Sat, 12 Oct 2024 13:55:09 +0000
Message-ID: <348097.patch.e7c04b24148a@nixpkgs.nixlore.dev>
In-Reply-To: <348097@nixpkgs.nixlore.dev>
References: <348097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348097/commits/e7c04b24148a11d25a6157db7e07264520f24328
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/eslint_d/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/eslint_d/default.nix b/pkgs/development/tools/eslint_d/default.nix
index 2db75a73cffc..6e6607372db9 100644
--- a/pkgs/development/tools/eslint_d/default.nix
+++ b/pkgs/development/tools/eslint_d/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildNpmPackage, fetchFromGitHub }:
+{ lib, buildNpmPackage, fetchFromGitHub, eslint_d, testers }:
 
 buildNpmPackage rec {
   pname = "eslint_d";
@@ -15,6 +15,8 @@ buildNpmPackage rec {
 
   dontNpmBuild = true;
 
+  passthru.tests.version = testers.testVersion { package = eslint_d; version = src.rev; };
+
   meta = with lib; {
     description = "Makes eslint the fastest linter on the planet";
     homepage = "https://github.com/mantoni/eslint_d.js";
