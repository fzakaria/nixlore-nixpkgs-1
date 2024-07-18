From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] autosuspend: 7.0.1 -> 7.0.2
Date: Thu, 18 Jul 2024 17:04:43 +0000
Message-ID: <328227.patch.b23d5f6129af@nixpkgs.nixlore.dev>
In-Reply-To: <328227@nixpkgs.nixlore.dev>
References: <328227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328227/commits/b23d5f6129afc312cf087fd42e6354bc78d1ad03
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/languitar/autosuspend/compare/refs/tags/v7.0.1...v7.0.2

Changelog: https://github.com/languitar/autosuspend/releases/tag/v7.0.2
---
 pkgs/by-name/au/autosuspend/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/autosuspend/package.nix b/pkgs/by-name/au/autosuspend/package.nix
index 479f6d69d736..16217b9f3fd6 100644
--- a/pkgs/by-name/au/autosuspend/package.nix
+++ b/pkgs/by-name/au/autosuspend/package.nix
@@ -6,7 +6,8 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "autosuspend";
-  version = "7.0.1";
+  version = "7.0.2";
+  pyproject = true;
 
   disabled = python3.pythonOlder "3.10";
 
@@ -14,9 +15,13 @@ python3.pkgs.buildPythonApplication rec {
     owner = "languitar";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-Zjo8H5PU6JezrBF0XBHvmePUTNeX74BX4NsHtPozcKs=";
+    hash = "sha256-QmZX5I1D1iYUQ6Ll0tkbpjzqaOIBaGAltKHwUqLB6uk=";
   };
 
+  build-system = with python3.pkgs; [
+    setuptools
+  ];
+
   dependencies = with python3.pkgs; [
     dbus-python
     icalendar
