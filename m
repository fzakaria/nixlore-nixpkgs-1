From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.automate-home: disable on Python 3.12
Date: Wed, 22 May 2024 11:15:26 +0000
Message-ID: <313647.patch.cd24c5e0cf8f@nixpkgs.nixlore.dev>
In-Reply-To: <313647@nixpkgs.nixlore.dev>
References: <313647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313647/commits/cd24c5e0cf8fe30dc68ae190f3e5ca0833895ac6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/automate-home/default.nix       | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/automate-home/default.nix b/pkgs/development/python-modules/automate-home/default.nix
index dde06a46a890..bfaa26afc761 100644
--- a/pkgs/development/python-modules/automate-home/default.nix
+++ b/pkgs/development/python-modules/automate-home/default.nix
@@ -1,16 +1,17 @@
 {
   lib,
+  aioredis,
+  apscheduler,
   buildPythonPackage,
+  ephem,
   fetchPypi,
+  hiredis,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
-  apscheduler,
-  hiredis,
-  aioredis,
-  ephem,
-  setuptools,
   pytz,
   pyyaml,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -18,7 +19,8 @@ buildPythonPackage rec {
   version = "0.9.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  # Typing issue
+  disabled = pythonOlder "3.8" || pythonAtLeast "3.12";
 
   src = fetchPypi {
     inherit pname version;
