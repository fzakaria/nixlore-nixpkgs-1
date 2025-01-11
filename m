From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.habluetooth: 3.7.0 -> 3.8.0
Date: Sat, 11 Jan 2025 09:49:27 +0000
Message-ID: <372890.patch.f3f0956ed86a@nixpkgs.nixlore.dev>
In-Reply-To: <372890@nixpkgs.nixlore.dev>
References: <372890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372890/commits/f3f0956ed86af91e9c002bc00400a179230720c1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/habluetooth/compare/refs/tags/v3.7.0...v3.8.0

Changelog: https://github.com/Bluetooth-Devices/habluetooth/blob/v3.8.0/CHANGELOG.md
---
 pkgs/development/python-modules/habluetooth/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/habluetooth/default.nix b/pkgs/development/python-modules/habluetooth/default.nix
index 6586cb052722..736a0c915342 100644
--- a/pkgs/development/python-modules/habluetooth/default.nix
+++ b/pkgs/development/python-modules/habluetooth/default.nix
@@ -9,6 +9,7 @@
   buildPythonPackage,
   cython,
   fetchFromGitHub,
+  freezegun,
   poetry-core,
   pytest-asyncio,
   pytest-codspeed,
@@ -20,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "habluetooth";
-  version = "3.7.0";
+  version = "3.8.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -29,7 +30,7 @@ buildPythonPackage rec {
     owner = "Bluetooth-Devices";
     repo = "habluetooth";
     tag = "v${version}";
-    hash = "sha256-wOWQaM1hfWaqLFIzwB7O1yOS/CJPvZ+aGbKzvAE2DAE=";
+    hash = "sha256-6sGbzDNkK9rGQOQysrOE5d+kx2adP9Poh3y2xpOHvj0=";
   };
 
   build-system = [
@@ -48,6 +49,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    freezegun
     pytest-asyncio
     pytest-codspeed
     pytest-cov-stub
