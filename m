From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vecs: init at 0.4.3
Date: Thu, 11 Jul 2024 02:11:38 +0000
Message-ID: <326237.patch.d329c17e7e4b@nixpkgs.nixlore.dev>
In-Reply-To: <326237@nixpkgs.nixlore.dev>
References: <326237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326237/commits/d329c17e7e4bb30f86fb55922780fc609f5c4f52
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vecs/default.nix           | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/vecs/default.nix

diff --git a/pkgs/development/python-modules/vecs/default.nix b/pkgs/development/python-modules/vecs/default.nix
new file mode 100644
index 000000000000..c36edefe7348
--- /dev/null
+++ b/pkgs/development/python-modules/vecs/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pythonRelaxDepsHook,
+  pgvector,
+  sqlalchemy,
+  psycopg2,
+  flupy,
+  deprecated,
+}:
+
+buildPythonPackage rec {
+  pname = "vecs";
+  version = "0.4.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-CmApQUOuxDvQNEu5I1tuV/j5GdECU49rmJ17hQlaMc4=";
+  };
+
+  build-system = [
+    setuptools
+    pythonRelaxDepsHook
+  ];
+
+  pythonRemoveDeps = [
+    # psycopg can be used from source rather than binary
+    "psycopg2-binary"
+  ];
+
+  dependencies = [
+    pgvector
+    sqlalchemy
+    psycopg2
+    flupy
+    deprecated
+  ];
+
+  meta = with lib; {
+    broken = (versionAtLeast pgvector.version "0.2.0");
+    description = "Postgres/pgvector Python Client";
+    homepage = "https://supabase.github.io/vecs/latest";
+    license = with licenses; [ mit ];
+    maintainers = [ maintainers.viraptor ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 14a7df4c8fb6..e916695da09b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16810,6 +16810,8 @@ self: super: with self; {
 
   vdirsyncer = callPackage ../development/python-modules/vdirsyncer { };
 
+  vecs = callPackage ../development/python-modules/vecs { };
+
   vector = callPackage ../development/python-modules/vector { };
 
   vehicle = callPackage ../development/python-modules/vehicle { };
