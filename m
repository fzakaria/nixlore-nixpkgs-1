From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.psycopg2-binary: init at 2.9.9
Date: Tue, 27 Aug 2024 03:57:30 +0000
Message-ID: <337621.patch.d3e7844bbc92@nixpkgs.nixlore.dev>
In-Reply-To: <337621@nixpkgs.nixlore.dev>
References: <337621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337621/commits/d3e7844bbc92f9ca715431397586d30dd2201293
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pscycopg2-binary is normally used in Python development to avoid having to build psycopg2 from source.
In nixpkgs we always want ot build from source whenever possible, but it can still be useful to provide a psycopg2-binary package.

This "fake" package exists to satisfy a dependency on psycopg2-binary, but still use the build from psycopg2.

cc @misuzu https://github.com/nix-community/pyproject.nix/issues/143
---
 doc/languages-frameworks/python.section.md          |  5 ++++-
 .../python-modules/psycopg2-binary/default.nix      | 13 +++++++++++++
 pkgs/top-level/python-packages.nix                  |  2 ++
 3 files changed, 19 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/psycopg2-binary/default.nix

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index ce83102acd84..833ff45c746e 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -369,8 +369,11 @@ In nixpkgs this is used to package Python packages with split binary/source dist
 ```nix
 mkPythonMetaPackage {
   pname = "pscycopg2-binary";
-  inherit (psycopg2) optional-dependencies version meta;
+  inherit (psycopg2) optional-dependencies version;
   dependencies = [ psycopg2 ];
+  meta = {
+    inherit (psycopg2.meta) description homepage;
+  };
 }
 ```
 
diff --git a/pkgs/development/python-modules/psycopg2-binary/default.nix b/pkgs/development/python-modules/psycopg2-binary/default.nix
new file mode 100644
index 000000000000..bf6afbfa845c
--- /dev/null
+++ b/pkgs/development/python-modules/psycopg2-binary/default.nix
@@ -0,0 +1,13 @@
+{
+  mkPythonMetaPackage,
+  psycopg2,
+}:
+mkPythonMetaPackage {
+  pname = "pscycopg2-binary";
+  inherit (psycopg2) version;
+  dependencies = [ psycopg2 ];
+  optional-dependencies = psycopg2.optional-dependencies or { };
+  meta = {
+    inherit (psycopg2.meta) description homepage;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5ca278ddb429..5292ba1d907e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10952,6 +10952,8 @@ self: super: with self; {
 
   psycopg2cffi = callPackage ../development/python-modules/psycopg2cffi { };
 
+  psycopg2-binary = callPackage ../development/python-modules/psycopg2-binary { };
+
   psygnal = callPackage ../development/python-modules/psygnal { };
 
   ptable = callPackage ../development/python-modules/ptable { };
