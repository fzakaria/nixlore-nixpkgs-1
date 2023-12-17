From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] normcap: 0.5.2 -> 0.5.4
Date: Sun, 17 Dec 2023 20:28:54 +0000
Message-ID: <275063.patch.11ec8e40ef34@nixpkgs.nixlore.dev>
In-Reply-To: <275063@nixpkgs.nixlore.dev>
References: <275063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275063/commits/11ec8e40ef34440e6319925897f0a60474e87623
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release: https://github.com/dynobo/normcap/releases/tag/v0.5.4

diff: https://github.com/dynobo/normcap/compare/v0.5.2...v0.5.4
---
 pkgs/by-name/no/normcap/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/normcap/package.nix b/pkgs/by-name/no/normcap/package.nix
index f007c9f85ecd..aa95580274b8 100644
--- a/pkgs/by-name/no/normcap/package.nix
+++ b/pkgs/by-name/no/normcap/package.nix
@@ -25,7 +25,7 @@ in
 
 ps.buildPythonApplication rec {
   pname = "normcap";
-  version = "0.5.2";
+  version = "0.5.4";
   format = "pyproject";
 
   disabled = ps.pythonOlder "3.9";
@@ -34,7 +34,7 @@ ps.buildPythonApplication rec {
     owner = "dynobo";
     repo = "normcap";
     rev = "refs/tags/v${version}";
-    hash = "sha256-WkC9sdi6fKEHnf2j+p8KjO+MNbHWDYn5HnjeYBZLUj4=";
+    hash = "sha256-bYja05U/JBwSij1J2LxN+c5Syrb4qzWSZY5+HNmC9Zo=";
   };
 
   postPatch = ''
@@ -43,6 +43,14 @@ ps.buildPythonApplication rec {
       --replace "addopts = [" "addopts_ = ["
   '';
 
+  pythonRemoveDeps = [
+    "pyside6-essentials"
+  ];
+
+  pythonRelaxDeps = [
+    "shiboken6"
+  ];
+
   nativeBuildInputs = [
     ps.pythonRelaxDepsHook
     ps.hatchling
@@ -51,6 +59,7 @@ ps.buildPythonApplication rec {
 
   propagatedBuildInputs = [
     ps.pyside6
+    ps.jeepney
   ];
 
   preFixup = ''
