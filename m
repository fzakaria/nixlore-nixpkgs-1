From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.guidata: put failing passthru.tests aside
Date: Wed, 14 May 2025 08:47:02 +0000
Message-ID: <406974.patch.572840e5b90e@nixpkgs.nixlore.dev>
In-Reply-To: <406974@nixpkgs.nixlore.dev>
References: <406974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406974/commits/572840e5b90e23853184146ea2324d72b6cdb31b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/guidata/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/guidata/default.nix b/pkgs/development/python-modules/guidata/default.nix
index 2acb39d51f16..4ec4ac679810 100644
--- a/pkgs/development/python-modules/guidata/default.nix
+++ b/pkgs/development/python-modules/guidata/default.nix
@@ -82,7 +82,6 @@ buildPythonPackage rec {
 
   passthru = {
     tests = {
-      # Should be compatible with all of these Qt implementations
       withPyQt6 = guidata.override {
         pyqt6 = pyqt6;
         qt6 = qt6;
@@ -95,6 +94,11 @@ buildPythonPackage rec {
         pyqt6 = pyqt5;
         qt6 = qt5;
       };
+    };
+    # Upstream doesn't officially supports all of them, although they use qtpy,
+    # see: https://github.com/PlotPyStack/PlotPy/issues/20 . See also the
+    # comment near this attribute at plotpy
+    knownFailingTests = {
       withPySide2 = guidata.override {
         pyqt6 = pyside2;
         qt6 = qt5;
