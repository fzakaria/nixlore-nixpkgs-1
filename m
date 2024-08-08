From: "Julius de Bruijn" <julius@nauk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.llm: 0.14 -> 0.15
Date: Thu, 08 Aug 2024 15:36:54 +0000
Message-ID: <333251.patch.d8a2d6328edf@nixpkgs.nixlore.dev>
In-Reply-To: <333251@nixpkgs.nixlore.dev>
References: <333251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333251/commits/d8a2d6328edf64c081951854d179e700278bf8ac
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index 388077b38944..7680577f6316 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -25,23 +25,23 @@
 let
   llm = buildPythonPackage rec {
     pname = "llm";
-    version = "0.14";
+    version = "0.15";
     pyproject = true;
 
+    build-system = [ setuptools ];
+
     disabled = pythonOlder "3.8";
 
     src = fetchFromGitHub {
       owner = "simonw";
       repo = "llm";
       rev = "refs/tags/${version}";
-      hash = "sha256-CgGVFUsntVkF0zORAtYQQMAeGtIwBbj9hE0Ei1OCGq4=";
+      hash = "sha256-PPmbqY9+OYGs4U3z3LHs7a3BjQ0AlRY6J+SKmCY3bXk=";
     };
 
     patches = [ ./001-disable-install-uninstall-commands.patch ];
 
-    nativeBuildInputs = [ setuptools ];
-
-    propagatedBuildInputs = [
+    dependencies = [
       click-default-group
       numpy
       openai
