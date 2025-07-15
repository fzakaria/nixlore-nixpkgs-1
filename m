From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ploomber-core: cleanup
Date: Tue, 15 Jul 2025 18:47:54 +0000
Message-ID: <425536.patch.314ffcd75ef3@nixpkgs.nixlore.dev>
In-Reply-To: <425536@nixpkgs.nixlore.dev>
References: <425536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425536/commits/314ffcd75ef334469987903b9d40fbd8eb7dfdd0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/ploomber-core/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/ploomber-core/default.nix b/pkgs/development/python-modules/ploomber-core/default.nix
index 73a1090a9270..9c7d8f377cc0 100644
--- a/pkgs/development/python-modules/ploomber-core/default.nix
+++ b/pkgs/development/python-modules/ploomber-core/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   setuptools,
   pyyaml,
   posthog,
@@ -12,9 +11,7 @@
 buildPythonPackage rec {
   pname = "ploomber-core";
   version = "0.2.25";
-
   pyproject = true;
-  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "ploomber";
@@ -39,11 +36,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "ploomber_core" ];
 
-  meta = with lib; {
+  meta = {
     description = "Core module shared across Ploomber projects";
     homepage = "https://github.com/ploomber/core";
     changelog = "https://github.com/ploomber/core/blob/${version}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ euxane ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ euxane ];
   };
 }
