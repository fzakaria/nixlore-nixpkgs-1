From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tftui: accept posthog 4
Date: Wed, 14 May 2025 18:46:00 +0000
Message-ID: <407112.patch.6174410ae7a3@nixpkgs.nixlore.dev>
In-Reply-To: <407112@nixpkgs.nixlore.dev>
References: <407112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407112/commits/6174410ae7a3284ba809dce327c9e63f1bf11c98
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tftui/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tf/tftui/package.nix b/pkgs/by-name/tf/tftui/package.nix
index d35e4f18ce54..be3d08a35b3e 100644
--- a/pkgs/by-name/tf/tftui/package.nix
+++ b/pkgs/by-name/tf/tftui/package.nix
@@ -2,11 +2,11 @@
   lib,
   fetchFromGitHub,
   makeWrapper,
-  python3,
+  python3Packages,
   enableUsageTracking ? false,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "tftui";
   version = "0.13.5";
   pyproject = true;
@@ -19,15 +19,17 @@ python3.pkgs.buildPythonApplication rec {
   };
 
   pythonRelaxDeps = [
+    "posthog"
     "textual"
   ];
 
-  nativeBuildInputs = with python3.pkgs; [
+  nativeBuildInputs = [
     makeWrapper
-    poetry-core
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  build-system = [ python3Packages.poetry-core ];
+
+  dependencies = with python3Packages; [
     posthog
     pyperclip
     requests
