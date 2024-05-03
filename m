From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.webexteamssdk: remove vendorized versioneer
Date: Fri, 03 May 2024 13:04:13 +0000
Message-ID: <308792.patch.5c2bf25ecc5c@nixpkgs.nixlore.dev>
In-Reply-To: <308792@nixpkgs.nixlore.dev>
References: <308792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308792/commits/5c2bf25ecc5c043f8024347609e51de60cff7cfd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webexteamssdk/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/webexteamssdk/default.nix b/pkgs/development/python-modules/webexteamssdk/default.nix
index 5c2f63323c8d..2322303e2e6e 100644
--- a/pkgs/development/python-modules/webexteamssdk/default.nix
+++ b/pkgs/development/python-modules/webexteamssdk/default.nix
@@ -7,6 +7,7 @@
 , requests
 , requests-toolbelt
 , setuptools
+, versioneer
 }:
 
 buildPythonPackage rec {
@@ -23,8 +24,14 @@ buildPythonPackage rec {
     hash = "sha256-xlkmXl4tVm48drXmkUijv9GNXzJcDnfSKbOMciPIRRo=";
   };
 
+  postPatch = ''
+    # Remove vendorized versioneer
+    rm versioneer.py
+  '';
+
   build-system = [
     setuptools
+    versioneer
   ];
 
   dependencies = [
