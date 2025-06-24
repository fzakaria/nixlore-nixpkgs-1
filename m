From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] python3Packages.plover: fixup
Date: Tue, 24 Jun 2025 14:52:10 +0000
Message-ID: <419593.patch.77975a4c8e0d@nixpkgs.nixlore.dev>
In-Reply-To: <419593@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593/commits/77975a4c8e0d77b27f9243dca4f3cfaec02c6029
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plover/default.nix | 7 ++++---
 pkgs/top-level/python-packages.nix                 | 1 +
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/plover/default.nix b/pkgs/development/python-modules/plover/default.nix
index 9c3cd4926213..bad751ded3a7 100644
--- a/pkgs/development/python-modules/plover/default.nix
+++ b/pkgs/development/python-modules/plover/default.nix
@@ -11,7 +11,6 @@
   babel,
   evdev,
   mock,
-  pyqt5,
   pyserial,
   pytestCheckHook,
   pytest-qt,
@@ -21,6 +20,8 @@
   wcwidth,
   wheel,
   xlib,
+  # Qt dependencies
+  pyqt,
   wrapQtAppsHook,
 }:
 
@@ -43,13 +44,13 @@ buildPythonPackage rec {
   build-system = [
     babel
     setuptools
-    pyqt5
+    pyqt
     wheel
   ];
   dependencies = [
     appdirs
     evdev
-    pyqt5
+    pyqt
     pyserial
     plover-stroke
     rtf-tokenize
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 77698ffa6057..146aafcc6f13 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12346,6 +12346,7 @@ self: super: with self; {
 
   plover = callPackage ../development/python-modules/plover {
     inherit (pkgs.libsForQt5) wrapQtAppsHook;
+    pyqt = self.pyqt5;
   };
 
   plover-stroke = callPackage ../development/python-modules/plover-stroke { };
