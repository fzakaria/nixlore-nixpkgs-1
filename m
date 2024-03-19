From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/67] Avoid top-level `with ...;` in pkgs/development/tools/skjold/default.nix
Date: Tue, 19 Mar 2024 23:08:15 +0000
Message-ID: <297289.patch.e3f451b470e9@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/e3f451b470e94b03cfd201202e91114363f8eda7
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/skjold/default.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/skjold/default.nix b/pkgs/development/tools/skjold/default.nix
index e827e727a957..926b862af0f1 100644
--- a/pkgs/development/tools/skjold/default.nix
+++ b/pkgs/development/tools/skjold/default.nix
@@ -4,6 +4,8 @@
 }:
 
 let
+  inherit (lib) licenses maintainers;
+
   py = python3.override {
     packageOverrides = self: super: {
       packaging = super.packaging.overridePythonAttrs (oldAttrs: rec {
@@ -17,8 +19,19 @@ let
       });
     };
   };
+
+  inherit (py.pkgs)
+    buildPythonApplication
+    click
+    packaging
+    poetry-core
+    pytestCheckHook
+    pytest-mock
+    pytest-watch
+    pyyaml
+    toml
+    ;
 in
-with py.pkgs;
 
 buildPythonApplication rec {
   pname = "skjold";
@@ -32,18 +45,18 @@ buildPythonApplication rec {
     hash = "sha256-rsdstzNZvokYfTjEyPrWR+0SJpf9wL0HAesq8+A+tPY=";
   };
 
-  nativeBuildInputs = with py.pkgs; [
+  nativeBuildInputs = [
     poetry-core
   ];
 
-  propagatedBuildInputs = with py.pkgs; [
+  propagatedBuildInputs = [
     click
     packaging
     pyyaml
     toml
   ];
 
-  nativeCheckInputs = with py.pkgs; [
+  nativeCheckInputs = [
     pytest-mock
     pytest-watch
     pytestCheckHook
@@ -71,7 +84,7 @@ buildPythonApplication rec {
     "skjold"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Tool to Python dependencies against security advisory databases";
     homepage = "https://github.com/twu/skjold";
     changelog = "https://github.com/twu/skjold/releases/tag/v${version}";
