From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.icalevents: refactor
Date: Mon, 09 Sep 2024 16:05:31 +0000
Message-ID: <340804.patch.3960718bd1a7@nixpkgs.nixlore.dev>
In-Reply-To: <340804@nixpkgs.nixlore.dev>
References: <340804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340804/commits/3960718bd1a74ca0021900ece38b6b79a821da15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove unused input
- fix pname misuse
- modernize attr names
---
 pkgs/development/python-modules/icalevents/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/icalevents/default.nix b/pkgs/development/python-modules/icalevents/default.nix
index 6b988932ac96..bf89ca6938db 100644
--- a/pkgs/development/python-modules/icalevents/default.nix
+++ b/pkgs/development/python-modules/icalevents/default.nix
@@ -5,7 +5,6 @@
   pythonOlder,
   pytestCheckHook,
   poetry-core,
-  datetime,
   httplib2,
   icalendar,
   python-dateutil,
@@ -21,17 +20,16 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "jazzband";
-    repo = pname;
+    repo = "icalevents";
     rev = "refs/tags/v${version}";
     hash = "sha256-JX4j2CsEY/bHrD7Rb9ru3C4T2e94mpC369nDN6Cv/I0=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
   ];
 
-  propagatedBuildInputs = [
-    datetime
+  dependencies = [
     httplib2
     icalendar
     python-dateutil
@@ -39,7 +37,6 @@ buildPythonPackage rec {
   ];
 
   pythonRelaxDeps = [
-    "datetime"
     "httplib2"
     "icalendar"
     "pytz"
