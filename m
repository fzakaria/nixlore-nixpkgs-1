From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python311Packages.holidays: refactor
Date: Wed, 03 Apr 2024 15:29:49 +0000
Message-ID: <301269.patch.4a900b9fb04d@nixpkgs.nixlore.dev>
In-Reply-To: <301269@nixpkgs.nixlore.dev>
References: <301269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301269/commits/4a900b9fb04d342b12ac13b96d2d74043fe1098e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/holidays/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
index 0ed4d2555673..f3b77a83f97d 100644
--- a/pkgs/development/python-modules/holidays/default.nix
+++ b/pkgs/development/python-modules/holidays/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     hash = "sha256-RwM4RtFIUSaM/e4kiHOMg97lZ4VknB1pOqGRuIe2ns8=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
 
     # l10n
@@ -52,7 +52,7 @@ buildPythonPackage rec {
     ./scripts/l10n/generate_mo_files.py
   '';
 
-  propagatedBuildInputs = [
+  dependencies = [
     python-dateutil
   ];
 
