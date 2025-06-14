From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datapoint: 0.12.1 -> 0.13.0
Date: Sat, 14 Jun 2025 19:30:01 +0000
Message-ID: <416773.patch.f0890f47a1a7@nixpkgs.nixlore.dev>
In-Reply-To: <416773@nixpkgs.nixlore.dev>
References: <416773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416773/commits/f0890f47a1a7c0edfd19ad16dfa017ae7e2c1621
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/EJEP/datapoint-python/compare/refs/tags/0.12.1...refs/tags/0.13.0

Changelog: https://github.com/EJEP/datapoint-python/blob/0.13.0/CHANGELOG.md
---
 .../python-modules/datapoint/default.nix            | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/datapoint/default.nix b/pkgs/development/python-modules/datapoint/default.nix
index 3196e966a087..07ba97fc1511 100644
--- a/pkgs/development/python-modules/datapoint/default.nix
+++ b/pkgs/development/python-modules/datapoint/default.nix
@@ -8,22 +8,19 @@
   requests,
   pytestCheckHook,
   requests-mock,
-  pythonOlder,
   versioningit,
 }:
 
 buildPythonPackage rec {
   pname = "datapoint";
-  version = "0.12.1";
+  version = "0.13.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
-    owner = "EJEP";
+    owner = "Perseudonymous";
     repo = "datapoint-python";
     tag = version;
-    hash = "sha256-caIbz/tMQbFKK5UVhYiEnGv3EoI3H2y5V4EDASQ253o=";
+    hash = "sha256-vgwuoG/2Lzo56cAiXEYNPsXQYfx8Cwg0NJgojDBxoug=";
   };
 
   postPatch = ''
@@ -51,8 +48,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python interface to the Met Office's Datapoint API";
-    homepage = "https://github.com/EJEP/datapoint-python";
-    changelog = "https://github.com/EJEP/datapoint-python/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/Perseudonymous/datapoint-python";
+    changelog = "https://github.com/Perseudonymous/datapoint-python/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
