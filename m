From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steamctl: init at 0.9.5
Date: Tue, 31 Dec 2024 17:16:20 +0000
Message-ID: <347186.c2566604338@nixpkgs.nixlore.dev>
In-Reply-To: <347186@nixpkgs.nixlore.dev>
References: <347186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347186#issuecomment-2566604338
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it would be good to enable pyproject for all packages.
```diff
diff --git a/pkgs/by-name/st/steamctl/package.nix b/pkgs/by-name/st/steamctl/package.nix
index e177a04103b6..f3e91ca2cdac 100644
--- a/pkgs/by-name/st/steamctl/package.nix
+++ b/pkgs/by-name/st/steamctl/package.nix
@@ -6,6 +6,7 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "steamctl";
   version = "0.9.5";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ValvePython";
diff --git a/pkgs/development/python-modules/gevent-eventemitter/default.nix b/pkgs/development/python-modules/gevent-eventemitter/default.nix
index 7afdda25e1c3..15026b7e3e64 100644
--- a/pkgs/development/python-modules/gevent-eventemitter/default.nix
+++ b/pkgs/development/python-modules/gevent-eventemitter/default.nix
@@ -9,6 +9,7 @@
 buildPythonPackage rec {
   pname = "gevent-eventemitter";
   version = "2.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rossengeorgiev";
diff --git a/pkgs/development/python-modules/steam/default.nix b/pkgs/development/python-modules/steam/default.nix
index dee336f10440..c09bcbc50c81 100644
--- a/pkgs/development/python-modules/steam/default.nix
+++ b/pkgs/development/python-modules/steam/default.nix
@@ -21,6 +21,7 @@
 buildPythonPackage rec {
   pname = "steam";
   version = "1.4.4";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ValvePython";
```
