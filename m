From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] handheld-daemon: 1.0.8 -> 1.1.0
Date: Sat, 30 Dec 2023 06:11:24 +0000
Message-ID: <277661.patch.f939675e04ac@nixpkgs.nixlore.dev>
In-Reply-To: <277661@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661/commits/f939675e04ac34d91b2d549a105de4b7b1446255
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handheld-daemon/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
index f590665a8292..e037c4da7086 100644
--- a/pkgs/by-name/ha/handheld-daemon/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon/package.nix
@@ -1,19 +1,21 @@
 { config
 , fetchFromGitHub
 , hidapi
+, kmod
 , lib
 , python3
+, toybox
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "handheld-daemon";
-  version = "1.0.8";
+  version = "1.1.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "hhd-dev";
     repo = "hhd";
-    rev = "6cb83a9833eebc81bd27bed57eb68ece15cdd7a6";
-    hash = "sha256-YfBi5UKaB+v+eDI8rcvqkogAYRU2kTc0NqvakhKxBOE=";
+    rev = "abe34c6841476f5b41afe30ee18ff3e510402d68";
+    hash = "sha256-ovLC1BQ98jUaDEMPBzWma4TYSzTF+yE/cMemFdJmqlE=";
   };
 
   pythonPath = with python3.pkgs; [
@@ -22,12 +24,11 @@ python3.pkgs.buildPythonApplication rec {
     rich
   ];
 
-  nativeBuildInputs = with python3.pkgs; [
-    setuptools
-  ];
-
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with python3.pkgs; [
     hidapi
+    kmod
+    setuptools
+    toybox
   ];
 
   # handheld-daemon contains a fork of the python module `hid`, so this hook
