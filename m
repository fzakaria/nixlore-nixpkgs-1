From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.pynfsclient: disable on > 3.13
Date: Sun, 05 Jan 2025 23:54:41 +0000
Message-ID: <371296.patch.ddc4da2c8ba0@nixpkgs.nixlore.dev>
In-Reply-To: <371296@nixpkgs.nixlore.dev>
References: <371296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371296/commits/ddc4da2c8ba0e7fff69575bf6a0930a491e810de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynfsclient/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pynfsclient/default.nix b/pkgs/development/python-modules/pynfsclient/default.nix
index cda64710c0c5..11b0d47f2939 100644
--- a/pkgs/development/python-modules/pynfsclient/default.nix
+++ b/pkgs/development/python-modules/pynfsclient/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  pythonAtLeast,
   setuptools,
 }:
 
@@ -10,6 +11,8 @@ buildPythonPackage rec {
   version = "0.1.5";
   pyproject = true;
 
+  disabled = pythonAtLeast "3.13";
+
   src = fetchPypi {
     pname = "pyNfsClient";
     inherit version;
