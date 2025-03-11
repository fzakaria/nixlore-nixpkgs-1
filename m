From: "0xthefr34k" <tayayassine6@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] 4.3.9 -> 4.3.10
Date: Tue, 11 Mar 2025 20:24:51 +0000
Message-ID: <389069.patch.51e633893c87@nixpkgs.nixlore.dev>
In-Reply-To: <389069@nixpkgs.nixlore.dev>
References: <389069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389069/commits/51e633893c879718881db61ce962a53f5066615f
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 38 +++++++-----------------------
 1 file changed, 8 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index db4ef4a0e90a..9955992d8850 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -1,9 +1,4 @@
-{
-  fetchPypi,
-  lib,
-  python3,
-  xorg,
-}:
+{ fetchPypi, lib, python3, xorg, }:
 python3.pkgs.buildPythonApplication rec {
   pname = "exegol";
   version = "4.3.10";
@@ -12,32 +7,18 @@ python3.pkgs.buildPythonApplication rec {
   # Project has no unit tests
   doCheck = false;
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'rich~=13.7.1' 'rich>=13.7.1'
-  '';
+  nativeBuildInputs = with python3.pkgs; [ pdm-backend ];
 
-  nativeBuildInputs = with python3.pkgs; [
-    pdm-backend
-  ];
-
-  propagatedBuildInputs =
-    with python3.pkgs;
-    [
-      pyyaml
-      gitpython
-      docker
-      requests
-      rich
-      argcomplete
-    ]
-    ++ [ xorg.xhost ];
+  propagatedBuildInputs = with python3.pkgs;
+    [ pyyaml gitpython docker requests rich argcomplete ] ++ [ xorg.xhost ];
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-BtOW7EBbFil7yyhL6uayTUUkDldI8+xxolfQZtX+00c=";
   };
 
+  pythonRelaxDeps = true;
+
   meta = with lib; {
     description = "Fully featured and community-driven hacking environment";
     longDescription = ''
@@ -52,10 +33,7 @@ python3.pkgs.buildPythonApplication rec {
     changelog = "https://github.com/ThePorgs/Exegol/releases/tag/${version}";
     license = licenses.gpl3Only;
     mainProgram = "exegol";
-    maintainers = with maintainers; [
-      _0b11stan
-      charB66
-      0xthefr34k
-    ];
+    maintainers = with maintainers; [ _0b11stan charB66 _0xthefr34k ];
   };
 }
+
