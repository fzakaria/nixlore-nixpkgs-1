From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus-borgmatic-exporter: refactor
Date: Mon, 23 Sep 2024 20:39:15 +0000
Message-ID: <344055.patch.f88c49e62e06@nixpkgs.nixlore.dev>
In-Reply-To: <344055@nixpkgs.nixlore.dev>
References: <344055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344055/commits/f88c49e62e064ec2fd4216222c56d9475237acbe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- relax prometheus-client
- add changelog to meta
---
 .../prometheus-borgmatic-exporter/package.nix | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
index ad02307ffa0e..9aef55d3ae19 100644
--- a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
@@ -1,34 +1,32 @@
 {
   lib,
+  borgmatic,
   fetchFromGitHub,
   python3Packages,
-  borgmatic,
 }:
+
 python3Packages.buildPythonApplication rec {
   pname = "prometheus-borgmatic-exporter";
   version = "0.2.5";
-    pyproject = true;
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "maxim-mityutko";
     repo = "borgmatic-exporter";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-SgP1utu4Eqs9214pYOT9wP0Ms7AUQH1A3czQF8+qBRo=";
   };
 
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-    pytest-mock
-  ];
+  pythonRelaxDeps = [ "prometheus-client" ];
 
-  buildInputs = [python3Packages.poetry-core];
+  build-system = with python3Packages; [ poetry-core ];
 
   propagatedBuildInputs =
     [ borgmatic ]
     ++ (with python3Packages; [
-      flask
       arrow
       click
+      flask
       loguru
       pretty-errors
       prometheus-client
@@ -36,9 +34,15 @@ python3Packages.buildPythonApplication rec {
       waitress
     ]);
 
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-mock
+  ];
+
   meta = with lib; {
     description = "Prometheus exporter for Borgmatic";
     homepage = "https://github.com/maxim-mityutko/borgmatic-exporter";
+    changelog = "https://github.com/maxim-mityutko/borgmatic-exporter/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ flandweber ];
     mainProgram = "borgmatic-exporter";
