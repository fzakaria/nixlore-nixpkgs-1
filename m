From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/4]_fixup!_python3.pkgs.dataclass-wizard:_0.22.2_?= =?utf-8?q?=E2=86=92_0.35.0?=
Date: Sat, 25 Jan 2025 19:30:09 +0000
Message-ID: <376785.patch.037b21fb11cd@nixpkgs.nixlore.dev>
In-Reply-To: <376785@nixpkgs.nixlore.dev>
References: <376785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376785/commits/037b21fb11cddaedcd22dc1e8e7aeb03a9eef02c
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dataclass-wizard/default.nix            | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dataclass-wizard/default.nix b/pkgs/development/python-modules/dataclass-wizard/default.nix
index fcd098912e46..5a7740982cc5 100644
--- a/pkgs/development/python-modules/dataclass-wizard/default.nix
+++ b/pkgs/development/python-modules/dataclass-wizard/default.nix
@@ -34,7 +34,10 @@ buildPythonPackage rec {
   optional-dependencies = {
     dotenv = [ python-dotenv ];
     timedelta = [ pytimeparse ];
-    toml = [ tomli tomli-w ];
+    toml = [
+      tomli
+      tomli-w
+    ];
     yaml = [ pyyaml ];
   };
 
@@ -45,7 +48,7 @@ buildPythonPackage rec {
 
   disabledTests = [
     # TypeError: dumps() got an unexpected keyword argument 'indent'
-    "test_catch_all"  # overly broad, but we're limited by pytest's selector syntax
+    "test_catch_all" # overly broad, but we're limited by pytest's selector syntax
     "test_toml_wizard_methods"
   ];
 
