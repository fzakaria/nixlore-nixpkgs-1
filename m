From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/56] python3Packages.dbus-python: fix cross
Date: Fri, 10 May 2024 14:59:17 +0000
Message-ID: <310607.patch.f2450a297af4@nixpkgs.nixlore.dev>
In-Reply-To: <310607@nixpkgs.nixlore.dev>
References: <310607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310607/commits/f2450a297af450efaeed63847749eb52bce39254
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks for dbus-run-session when tests are enabled, which is only
provided through nativeCheckInputs (or buildInputs when not cross
compiling).
---
 pkgs/development/python-modules/dbus-python/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-python/default.nix b/pkgs/development/python-modules/dbus-python/default.nix
index 4e6f67f0a8ec..9b572c41003a 100644
--- a/pkgs/development/python-modules/dbus-python/default.nix
+++ b/pkgs/development/python-modules/dbus-python/default.nix
@@ -15,7 +15,7 @@
 , dbus-glib
 }:
 
-buildPythonPackage rec {
+lib.fix (finalPackage: buildPythonPackage rec {
   pname = "dbus-python";
   version = "1.3.2";
   pyproject = true;
@@ -67,6 +67,10 @@ buildPythonPackage rec {
     "-Cbuild-dir=_meson-build"
   ];
 
+  mesonFlags = [
+    (lib.mesonBool "tests" finalPackage.doCheck)
+  ];
+
   # workaround bug in meson-python
   # https://github.com/mesonbuild/meson-python/issues/240
   postInstall = ''
@@ -98,4 +102,4 @@ buildPythonPackage rec {
     platforms = dbus.meta.platforms;
     maintainers = with maintainers; [ ];
   };
-}
+})
