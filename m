From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] regolith-rofication: init at 1.5.0
Date: Mon, 10 Mar 2025 06:40:02 +0000
Message-ID: <388609.patch.81917ca0aca8@nixpkgs.nixlore.dev>
In-Reply-To: <388609@nixpkgs.nixlore.dev>
References: <388609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388609/commits/81917ca0aca8b8b6d2ae64d6cf07af1e11d3c7f3
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regolith-rofication/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/regolith-rofication/package.nix b/pkgs/by-name/re/regolith-rofication/package.nix
index 56b48fc4c47d..a969f8b5df3c 100644
--- a/pkgs/by-name/re/regolith-rofication/package.nix
+++ b/pkgs/by-name/re/regolith-rofication/package.nix
@@ -1,4 +1,8 @@
-{ lib, python3, fetchFromGitHub, }:
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "regolith-rofication";
@@ -12,9 +16,15 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-Bn57hHuW1yGxBBSiqXCIAbhB5ayY9TvZ8Mfn8I47y8E=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [ dbus-python pygobject3 ];
+  propagatedBuildInputs = with python3.pkgs; [
+    dbus-python
+    pygobject3
+  ];
 
-  build-system = [ python3.pkgs.setuptools python3.pkgs.wheel ];
+  build-system = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
 
   pythonImportsCheck = [ "rofication" ];
 
@@ -23,5 +33,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/regolith-linux/regolith-rofication";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ sandptel ];
+    mainProgram = "rofication-daemon";
   };
 }
