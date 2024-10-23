From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.cf-xarray: disable on unsupported Python releases
Date: Wed, 23 Oct 2024 02:40:48 +0000
Message-ID: <350613.patch.1fab05191ab4@nixpkgs.nixlore.dev>
In-Reply-To: <350613@nixpkgs.nixlore.dev>
References: <350613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350613/commits/1fab05191ab42fcc6f56f81085bca0803a8a163b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cf-xarray/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/cf-xarray/default.nix b/pkgs/development/python-modules/cf-xarray/default.nix
index fbd231797ed9..134be4a525a1 100644
--- a/pkgs/development/python-modules/cf-xarray/default.nix
+++ b/pkgs/development/python-modules/cf-xarray/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
 
   # build-system
   setuptools,
@@ -27,6 +28,8 @@ buildPythonPackage rec {
   version = "0.10.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.10";
+
   src = fetchFromGitHub {
     owner = "xarray-contrib";
     repo = "cf-xarray";
