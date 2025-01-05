From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] jwt-cli: add passthru.updateScript
Date: Sun, 05 Jan 2025 21:08:56 +0000
Message-ID: <371254.patch.5bbeabe20c92@nixpkgs.nixlore.dev>
In-Reply-To: <371254@nixpkgs.nixlore.dev>
References: <371254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371254/commits/5bbeabe20c92b39d2a7cd1b4104fe5fb75930747
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/jwt-cli/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/jwt-cli/default.nix b/pkgs/tools/security/jwt-cli/default.nix
index 06082f4d8101..1f84fd3dd7be 100644
--- a/pkgs/tools/security/jwt-cli/default.nix
+++ b/pkgs/tools/security/jwt-cli/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  gitUpdater,
   installShellFiles,
   rustPlatform,
   Security,
@@ -38,6 +39,8 @@ rustPlatform.buildRustPackage rec {
       | grep -q 'John Doe'
   '';
 
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     description = "Super fast CLI tool to decode and encode JWTs";
     homepage = "https://github.com/mike-engel/jwt-cli";
