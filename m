From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nominatim: add nixos test
Date: Wed, 25 Jun 2025 21:46:45 +0000
Message-ID: <420050.patch.0c97d620be7b@nixpkgs.nixlore.dev>
In-Reply-To: <420050@nixpkgs.nixlore.dev>
References: <420050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420050/commits/0c97d620be7bf43272914edf9c83974d4dc68aa3
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nominatim/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nominatim/package.nix b/pkgs/by-name/no/nominatim/package.nix
index add1001d86ef..d6c272e0f2a9 100644
--- a/pkgs/by-name/no/nominatim/package.nix
+++ b/pkgs/by-name/no/nominatim/package.nix
@@ -7,6 +7,7 @@
   python3Packages,
 
   nominatim, # required for testVersion
+  nixosTests,
   testers,
 }:
 
@@ -64,8 +65,9 @@ python3Packages.buildPythonApplication rec {
 
   pythonImportsCheck = [ "nominatim_db" ];
 
-  passthru = {
-    tests.version = testers.testVersion { package = nominatim; };
+  passthru.tests = {
+    version = testers.testVersion { package = nominatim; };
+    inherit (nixosTests) nominatim;
   };
 
   meta = {
