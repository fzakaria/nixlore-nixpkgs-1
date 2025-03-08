From: "Fang-Pen Lin" <hello@fangpenlin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beanhub-import: 1.0.7 -> 1.2.0
Date: Sat, 08 Mar 2025 06:51:59 +0000
Message-ID: <388138.patch.f9eb7be8f606@nixpkgs.nixlore.dev>
In-Reply-To: <388138@nixpkgs.nixlore.dev>
References: <388138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388138/commits/f9eb7be8f606814f679e8cbced4cfff0b8df76ed
X-GitHub-Login: fangpenlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beanhub-import/default.nix       | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/beanhub-import/default.nix b/pkgs/development/python-modules/beanhub-import/default.nix
index f1be289c5995..f402db8fa10b 100644
--- a/pkgs/development/python-modules/beanhub-import/default.nix
+++ b/pkgs/development/python-modules/beanhub-import/default.nix
@@ -7,8 +7,8 @@
   beancount-black,
   beancount-parser,
   beanhub-extract,
+  hatchling,
   jinja2,
-  poetry-core,
   pydantic,
   pytz,
   pyyaml,
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "beanhub-import";
-  version = "1.0.7";
+  version = "1.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -25,10 +25,15 @@ buildPythonPackage rec {
     owner = "LaunchPlatform";
     repo = "beanhub-import";
     tag = version;
-    hash = "sha256-lafSOk+MS9MqB9KSxVR7S1HJJ6R6RZeCrFK8JGCZAIg=";
+    hash = "sha256-oExJ8BWJmJkJMGGIYp+Xtf0rzUcQKD8YKo51E+KbRN0=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
+
+  pythonRelaxDeps = [
+    # pytz>=2023.1,<2025, but we have 2025.1
+    "pytz"
+  ];
 
   dependencies = [
     beancount-black
