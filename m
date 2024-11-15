From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyside6: fix eval on linux
Date: Fri, 15 Nov 2024 06:13:41 +0000
Message-ID: <356081.patch.6bd56f238829@nixpkgs.nixlore.dev>
In-Reply-To: <356081@nixpkgs.nixlore.dev>
References: <356081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356081/commits/6bd56f2388295262fc44f673f8bb89da318c2249
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyside6/default.nix        | 25 +++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
index 840af05e4bab..f55d5dee6fef 100644
--- a/pkgs/development/python-modules/pyside6/default.nix
+++ b/pkgs/development/python-modules/pyside6/default.nix
@@ -94,19 +94,18 @@ stdenv.mkDerivation (finalAttrs: {
     pythonImportsCheckHook
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ moveBuildTree ];
 
-  buildInputs =
-    python.pkgs.qt6.darwinVersionInputs
-    ++ (
-      if stdenv.hostPlatform.isLinux then
-        # qtwebengine fails under darwin
-        # see https://github.com/NixOS/nixpkgs/pull/312987
-        packages ++ [ python.pkgs.qt6.qtwebengine ]
-      else
-        [
-          qt_linked
-          cups
-        ]
-    );
+  buildInputs = (
+    if stdenv.hostPlatform.isLinux then
+      # qtwebengine fails under darwin
+      # see https://github.com/NixOS/nixpkgs/pull/312987
+      packages ++ [ python.pkgs.qt6.qtwebengine ]
+    else
+      python.pkgs.qt6.darwinVersionInputs
+      ++ [
+        qt_linked
+        cups
+      ]
+  );
 
   propagatedBuildInputs = [ shiboken6 ];
 
