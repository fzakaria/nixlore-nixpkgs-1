From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbus-next: refactor
Date: Thu, 16 May 2024 17:58:38 +0000
Message-ID: <312277.patch.d59f31622bb6@nixpkgs.nixlore.dev>
In-Reply-To: <312277@nixpkgs.nixlore.dev>
References: <312277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312277/commits/d59f31622bb6448895a8b8d09e4ccf0d9a0483fa
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbus-next/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-next/default.nix b/pkgs/development/python-modules/dbus-next/default.nix
index 0ce5b2f90394..06af9630188b 100644
--- a/pkgs/development/python-modules/dbus-next/default.nix
+++ b/pkgs/development/python-modules/dbus-next/default.nix
@@ -3,21 +3,26 @@
 , buildPythonPackage
 , fetchFromGitHub
 , python
+, setuptools
 , dbus, pytest, pytest-cov, pytest-asyncio, pytest-timeout
 }:
 
 buildPythonPackage rec {
   pname = "dbus-next";
   version = "0.2.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "altdesktop";
     repo = "python-dbus-next";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-EKEQZFRUe+E65Z6DNCJFL5uCI5kbXrN7Tzd4O0X5Cqo=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   nativeCheckInputs = [
     dbus
     pytest
