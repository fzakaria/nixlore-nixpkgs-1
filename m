From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/25] Avoid top-level `with ...;` in pkgs/tools/misc/cyclonedx-python/default.nix
Date: Tue, 26 Mar 2024 19:01:23 +0000
Message-ID: <299278.patch.4256861add24@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/4256861add24ef0eedecd36b340da71ec7ea3a87
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cyclonedx-python/default.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/cyclonedx-python/default.nix b/pkgs/tools/misc/cyclonedx-python/default.nix
index fa5be39000af..a33a0d1ea140 100644
--- a/pkgs/tools/misc/cyclonedx-python/default.nix
+++ b/pkgs/tools/misc/cyclonedx-python/default.nix
@@ -19,8 +19,19 @@ let
       });
     };
   };
+
+  inherit (py.pkgs)
+    buildPythonApplication
+    chardet
+    cyclonedx-python-lib
+    packageurl-python
+    pip-requirements-parser
+    poetry-core
+    pythonRelaxDepsHook
+    setuptools
+    toml
+    ;
 in
-with py.pkgs;
 
 python3.pkgs.buildPythonApplication rec {
   pname = "cyclonedx-python";
@@ -34,12 +45,12 @@ python3.pkgs.buildPythonApplication rec {
     sha256 = "sha256-jU/0FkQCyph59TnEE+lckJXsU9whfvWp7dkdfzprYw8=";
   };
 
-  nativeBuildInputs = with py.pkgs; [
+  nativeBuildInputs = [
     poetry-core
     pythonRelaxDepsHook
   ];
 
-  propagatedBuildInputs = with py.pkgs; [
+  propagatedBuildInputs = [
     chardet
     cyclonedx-python-lib
     packageurl-python
