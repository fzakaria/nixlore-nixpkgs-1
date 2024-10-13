From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openshot-qt: change python3 inputs
Date: Sun, 13 Oct 2024 13:33:00 +0000
Message-ID: <348263.patch.d242bb49ea39@nixpkgs.nixlore.dev>
In-Reply-To: <348263@nixpkgs.nixlore.dev>
References: <348263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348263/commits/d242bb49ea396f545f2555b8f915b308042c0989
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/openshot-qt/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix                 | 4 +---
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/video/openshot-qt/default.nix b/pkgs/applications/video/openshot-qt/default.nix
index ec6e309e9b82..1b5ce81d6443 100644
--- a/pkgs/applications/video/openshot-qt/default.nix
+++ b/pkgs/applications/video/openshot-qt/default.nix
@@ -5,7 +5,7 @@
 , doxygen
 , gtk3
 , libopenshot
-, python3
+, python311
 , qtbase
 , qtsvg
 , qtwayland
@@ -24,7 +24,7 @@ let
     hash = "sha256-zZZ7C/1+Qh7KS1WJ8YWkhFgw0+UHJhjk+145u9/TBcI=";
   };
 in
-mkDerivationWith python3.pkgs.buildPythonApplication {
+mkDerivationWith python311.pkgs.buildPythonApplication {
   inherit pname version src;
 
   outputs = [ "out" ]; # "lib" can't be split
@@ -41,7 +41,7 @@ mkDerivationWith python3.pkgs.buildPythonApplication {
     wayland
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  propagatedBuildInputs = with python311.pkgs; [
     httplib2
     libopenshot
     pyqtwebengine
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b15df4f0cfde..6fd289f15169 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15119,9 +15119,7 @@ with pkgs;
     graalvmDrv = graalvm-ce;
   }).override;
 
-  openshot-qt = libsForQt5.callPackage ../applications/video/openshot-qt {
-    python3 = python311;
-  };
+  openshot-qt = libsForQt5.callPackage ../applications/video/openshot-qt { };
 
   lingua-franca = callPackage ../development/compilers/lingua-franca { };
 
