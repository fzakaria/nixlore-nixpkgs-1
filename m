From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/61] python313Packages.home-assistant-bluetooth: 1.13.0 -> 1.13.1
Date: Sun, 02 Mar 2025 20:03:46 +0000
Message-ID: <386461.patch.027739139b95@nixpkgs.nixlore.dev>
In-Reply-To: <386461@nixpkgs.nixlore.dev>
References: <386461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386461/commits/027739139b95dc1039024180bf222550ccd72266
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/home-assistant-bluetooth/compare/refs/tags/v1.13.0...v1.13.1

Changelog: https://github.com/home-assistant-libs/home-assistant-bluetooth/blob/v1.13.1/CHANGELOG.md
---
 .../home-assistant-bluetooth/default.nix      | 21 +++++++------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/home-assistant-bluetooth/default.nix b/pkgs/development/python-modules/home-assistant-bluetooth/default.nix
index 881ffeec97a6..4fe4e650fc12 100644
--- a/pkgs/development/python-modules/home-assistant-bluetooth/default.nix
+++ b/pkgs/development/python-modules/home-assistant-bluetooth/default.nix
@@ -5,7 +5,6 @@
   pythonOlder,
 
   # build-system
-  cython,
   poetry-core,
   setuptools,
 
@@ -14,12 +13,13 @@
 
   # tests
   bleak,
+  pytest-cov-stub,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "home-assistant-bluetooth";
-  version = "1.13.0";
+  version = "1.13.1";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -28,16 +28,10 @@ buildPythonPackage rec {
     owner = "home-assistant-libs";
     repo = "home-assistant-bluetooth";
     tag = "v${version}";
-    hash = "sha256-+2bw4im09TyjJ5/7ct42ZCFwU7yKWQnbSo7b+44VtpE=";
+    hash = "sha256-piX812Uzd2F8A8+IF/17N+xy6ENpfRVJ1BxsAxL5aj0=";
   };
 
-  postPatch = ''
-    # drop pytest parametrization (coverage, etc.)
-    sed -i '/addopts/d' pyproject.toml
-  '';
-
   build-system = [
-    cython
     poetry-core
     setuptools
   ];
@@ -46,16 +40,17 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     bleak
+    pytest-cov-stub
     pytestCheckHook
   ];
 
   pythonImportsCheck = [ "home_assistant_bluetooth" ];
 
-  meta = with lib; {
+  meta = {
     description = "Basic bluetooth models used by Home Assistant";
-    changelog = "https://github.com/home-assistant-libs/home-assistant-bluetooth/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/home-assistant-libs/home-assistant-bluetooth/blob/${src.tag}/CHANGELOG.md";
     homepage = "https://github.com/home-assistant-libs/home-assistant-bluetooth";
-    license = licenses.asl20;
-    maintainers = teams.home-assistant.members;
+    license = lib.licenses.asl20;
+    maintainers = lib.teams.home-assistant.members;
   };
 }
