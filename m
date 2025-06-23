From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python313Packages.openstackdocstheme: drop disabled
Date: Mon, 23 Jun 2025 13:30:24 +0000
Message-ID: <419263.patch.2032774c5194@nixpkgs.nixlore.dev>
In-Reply-To: <419263@nixpkgs.nixlore.dev>
References: <419263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419263/commits/2032774c51941c658f7ba13d4909a8358138dc77
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works just fine on 3.13 and upstream is just slow updating the
metadata.
---
 pkgs/development/python-modules/openstackdocstheme/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/openstackdocstheme/default.nix b/pkgs/development/python-modules/openstackdocstheme/default.nix
index 3674840098b6..b2bf0e31080f 100644
--- a/pkgs/development/python-modules/openstackdocstheme/default.nix
+++ b/pkgs/development/python-modules/openstackdocstheme/default.nix
@@ -5,7 +5,6 @@
   dulwich,
   pbr,
   sphinx,
-  pythonAtLeast,
   setuptools,
 }:
 
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "3.5.0";
   pyproject = true;
 
-  disabled = pythonAtLeast "3.13";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-3h1dXtIMk1/CgbUP30ppUo+Q8qdb7PQtGIRD9eGWwJ8=";
