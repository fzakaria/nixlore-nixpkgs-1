From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] smassh: 3.1.4 -> 3.1.5
Date: Tue, 01 Oct 2024 02:31:46 +0000
Message-ID: <345631.patch.ca8c9f103a5b@nixpkgs.nixlore.dev>
In-Reply-To: <345631@nixpkgs.nixlore.dev>
References: <345631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345631/commits/ca8c9f103a5b7c49d3d447b40d3272d2edda75b2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smassh/package.nix | 28 +++++++++-------------------
 1 file changed, 9 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/sm/smassh/package.nix b/pkgs/by-name/sm/smassh/package.nix
index fb3de46e9ff9..cb8cd86814d8 100644
--- a/pkgs/by-name/sm/smassh/package.nix
+++ b/pkgs/by-name/sm/smassh/package.nix
@@ -11,38 +11,28 @@ let
 in
 python3.pkgs.buildPythonApplication rec {
   pname = "smassh";
-  version = "3.1.4";
+  version = "3.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kraanzu";
     repo = "smassh";
     rev = "v${version}";
-    hash = "sha256-MeLub6zeviY7yyPP2FI9b37nUwHZbxW6onuFXSkmvqk";
+    hash = "sha256-1XwuvEDROG4XLUs9uP7VKBOnho4WMyrZU884U+OMHkQ=";
   };
 
   nativeBuildInputs = with python3.pkgs; [ poetry-core ];
 
+  pythonRelaxDeps = [
+    "platformdirs"
+    "textual"
+  ];
+
   propagatedBuildInputs = with python3.pkgs; [
-    appdirs
     click
+    platformdirs
     requests
-    (textual.overridePythonAttrs (oldAttrs: {
-      version = "0.52.1";
-      src = fetchFromGitHub {
-        owner = "Textualize";
-        repo = "textual";
-        rev = "refs/tags/v0.52.1";
-        hash = "sha256-a5v8HS6ZswQOl/jIypFJTk+MuMsu89H2pAAlWMPkLjI=";
-      };
-      disabledTests = [
-        "test_tracked_slugs"
-        "test_textual_env_var"
-        "test_register_language"
-        "test_register_language_existing_language"
-        "test_language_binary_missing"
-      ];
-    }))
+    textual
   ];
 
   # No tests available
