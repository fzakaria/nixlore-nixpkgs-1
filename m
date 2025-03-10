From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] regolith-rofication: init at 1.5.0
Date: Mon, 10 Mar 2025 06:40:00 +0000
Message-ID: <388609.patch.4369fedae051@nixpkgs.nixlore.dev>
In-Reply-To: <388609@nixpkgs.nixlore.dev>
References: <388609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388609/commits/4369fedae051da2506ad804e486bd7aa3b9f5f0e
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regolith-rofication/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/re/regolith-rofication/package.nix b/pkgs/by-name/re/regolith-rofication/package.nix
index 606a4a385a53..ddf5f256ce47 100644
--- a/pkgs/by-name/re/regolith-rofication/package.nix
+++ b/pkgs/by-name/re/regolith-rofication/package.nix
@@ -1,8 +1,4 @@
-{ lib
-, python3
-, fetchFromGitHub
-,
-}:
+{ lib, python3, fetchFromGitHub, }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "regolith-rofication";
@@ -18,14 +14,9 @@ python3.pkgs.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3.pkgs; [ dbus-python pygobject3 ];
 
-  build-system = [
-    python3.pkgs.setuptools
-    python3.pkgs.wheel
-  ];
+  build-system = [ python3.pkgs.setuptools python3.pkgs.wheel ];
 
-  pythonImportsCheck = [
-    "rofication"
-  ];
+  pythonImportsCheck = [ "rofication" ];
 
   meta = {
     description = "Notification system that provides a Rofi front-end";
