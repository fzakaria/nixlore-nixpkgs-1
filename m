From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.parselmouth: fix build
Date: Sun, 08 Dec 2024 12:05:38 +0000
Message-ID: <363189.patch.233933ef7795@nixpkgs.nixlore.dev>
In-Reply-To: <363189@nixpkgs.nixlore.dev>
References: <363189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363189/commits/233933ef7795167a03506d7d8ae63832810a78c2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5c1b62b3d9346fc7c9a32b5ca646d75040725825)
---
 pkgs/development/python-modules/parselmouth/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/parselmouth/default.nix b/pkgs/development/python-modules/parselmouth/default.nix
index 78417fe48c0b..183ee3100fd8 100644
--- a/pkgs/development/python-modules/parselmouth/default.nix
+++ b/pkgs/development/python-modules/parselmouth/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "YannickJadoul";
     repo = "Parselmouth";
-    rev = "v${version}";
+    tag = "v${version}";
     fetchSubmodules = true;
     hash = "sha256-/Hde/DpSbmHs8WF3PAk4esYuMgOX6SxMaYJrrHYr/ZU=";
   };
@@ -47,6 +47,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pytestFlagsArray = [
+    "--run-praat-tests"
+    "-v"
+  ];
+
   pythonImportsCheck = [ "parselmouth" ];
 
   meta = {
