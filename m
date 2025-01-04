From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python313Packages.netbox-plugin-prometheus-sd: update homepage
Date: Sat, 04 Jan 2025 21:53:54 +0000
Message-ID: <370989.patch.8c52579ad9f9@nixpkgs.nixlore.dev>
In-Reply-To: <370989@nixpkgs.nixlore.dev>
References: <370989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370989/commits/8c52579ad9f9a7575a16642cf08340125837f915
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
---
 .../python-modules/netbox-plugin-prometheus-sd/default.nix  | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix b/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
index 65475c92807d..3d7a338be24c 100644
--- a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
+++ b/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   netbox,
   poetry-core,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -11,6 +12,8 @@ buildPythonPackage rec {
   version = "1.1.1";
   pyproject = true;
 
+  disabled = pythonOlder "3.8";
+
   src = fetchFromGitHub {
     owner = "FlxPeters";
     repo = "netbox-plugin-prometheus-sd";
@@ -30,7 +33,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Netbox plugin to provide Netbox entires to Prometheus HTTP service discovery";
-    homepage = "https://pypi.org/project/netbox-plugin-prometheus-sd/";
+    homepage = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd";
+    changelog = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ xanderio ];
   };
