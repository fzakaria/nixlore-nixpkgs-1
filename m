From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] jwt-cli: remove with lib;
Date: Sun, 05 Jan 2025 21:08:55 +0000
Message-ID: <371254.patch.64f7305e3b4c@nixpkgs.nixlore.dev>
In-Reply-To: <371254@nixpkgs.nixlore.dev>
References: <371254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371254/commits/64f7305e3b4c7fd872870d08a2827e63766bac20
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/jwt-cli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/jwt-cli/default.nix b/pkgs/tools/security/jwt-cli/default.nix
index 9fc3f9c84416..06082f4d8101 100644
--- a/pkgs/tools/security/jwt-cli/default.nix
+++ b/pkgs/tools/security/jwt-cli/default.nix
@@ -38,12 +38,12 @@ rustPlatform.buildRustPackage rec {
       | grep -q 'John Doe'
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Super fast CLI tool to decode and encode JWTs";
     homepage = "https://github.com/mike-engel/jwt-cli";
     changelog = "https://github.com/mike-engel/jwt-cli/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ rycee ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rycee ];
     mainProgram = "jwt";
   };
 }
