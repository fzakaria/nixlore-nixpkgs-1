From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python312Packages.mcdreforged: use versionCheckHook
Date: Sun, 15 Dec 2024 13:51:21 +0000
Message-ID: <365373.patch.5820c2b636f0@nixpkgs.nixlore.dev>
In-Reply-To: <365373@nixpkgs.nixlore.dev>
References: <365373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365373/commits/5820c2b636f065eb055ec1ab16acc7bdce59cb17
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mcdreforged/default.nix           | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/mcdreforged/default.nix b/pkgs/development/python-modules/mcdreforged/default.nix
index c9a59aa95b56..c86318481bcf 100644
--- a/pkgs/development/python-modules/mcdreforged/default.nix
+++ b/pkgs/development/python-modules/mcdreforged/default.nix
@@ -15,8 +15,7 @@
   typing-extensions,
   pathspec,
   pytestCheckHook,
-  testers,
-  mcdreforged,
+  versionCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -47,11 +46,12 @@ buildPythonPackage rec {
     pathspec
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    versionCheckHook
+  ];
 
-  passthru.tests = {
-    version = testers.testVersion { package = mcdreforged; };
-  };
+  versionCheckProgramArg = [ "--version" ];
 
   meta = {
     description = "Rewritten version of MCDaemon, a python tool to control your Minecraft server";
