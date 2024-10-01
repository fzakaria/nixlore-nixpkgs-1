From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] smassh: fix textual version
Date: Tue, 01 Oct 2024 02:31:45 +0000
Message-ID: <345631.patch.c15e8505e183@nixpkgs.nixlore.dev>
In-Reply-To: <345631@nixpkgs.nixlore.dev>
References: <345631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345631/commits/c15e8505e1839e21eda59912ccab125c312e5fbc
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smassh/package.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sm/smassh/package.nix b/pkgs/by-name/sm/smassh/package.nix
index 15ca2dd6ac35..fb3de46e9ff9 100644
--- a/pkgs/by-name/sm/smassh/package.nix
+++ b/pkgs/by-name/sm/smassh/package.nix
@@ -23,13 +23,26 @@ python3.pkgs.buildPythonApplication rec {
 
   nativeBuildInputs = with python3.pkgs; [ poetry-core ];
 
-  pythonRelaxDeps = [ "textual" ];
-
   propagatedBuildInputs = with python3.pkgs; [
-    textual
     appdirs
     click
     requests
+    (textual.overridePythonAttrs (oldAttrs: {
+      version = "0.52.1";
+      src = fetchFromGitHub {
+        owner = "Textualize";
+        repo = "textual";
+        rev = "refs/tags/v0.52.1";
+        hash = "sha256-a5v8HS6ZswQOl/jIypFJTk+MuMsu89H2pAAlWMPkLjI=";
+      };
+      disabledTests = [
+        "test_tracked_slugs"
+        "test_textual_env_var"
+        "test_register_language"
+        "test_register_language_existing_language"
+        "test_language_binary_missing"
+      ];
+    }))
   ];
 
   # No tests available
