From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.hassil: 2.2.3 -> 3.0.1
Date: Fri, 04 Apr 2025 04:40:05 +0000
Message-ID: <395928.patch.9e0881cb51cc@nixpkgs.nixlore.dev>
In-Reply-To: <395928@nixpkgs.nixlore.dev>
References: <395928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395928/commits/9e0881cb51ccbfc04e55270a0be4ccc9df4e3c80
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant/hassil/compare/refs/tags/v2.2.3...v3.0.1

Changelog: https://github.com/home-assistant/hassil/blob/v3.0.1/CHANGELOG.md
---
 pkgs/development/python-modules/hassil/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/hassil/default.nix b/pkgs/development/python-modules/hassil/default.nix
index 93d6c4883b6f..909580bba681 100644
--- a/pkgs/development/python-modules/hassil/default.nix
+++ b/pkgs/development/python-modules/hassil/default.nix
@@ -15,19 +15,16 @@
   pytestCheckHook,
 }:
 
-let
+buildPythonPackage rec {
   pname = "hassil";
-  version = "2.2.3";
-in
-buildPythonPackage {
-  inherit pname version;
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant";
     repo = "hassil";
     tag = "v${version}";
-    hash = "sha256-rP7F0BovD0Klf06lywo+1uFhPf+dS0qbNBZluun8+cE=";
+    hash = "sha256-kEICJSiKp10BMExFR+QFHfVcqV8TfD7Di/a6muPpwZY=";
   };
 
   build-system = [ setuptools ];
@@ -37,10 +34,12 @@ buildPythonPackage {
     unicode-rbnf
   ];
 
+  pythonImportsCheck = [ "hassil" ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
-    changelog = "https://github.com/home-assistant/hassil/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/home-assistant/hassil/blob/${src.tag}/CHANGELOG.md";
     description = "Intent parsing for Home Assistant";
     mainProgram = "hassil";
     homepage = "https://github.com/home-assistant/hassil";
