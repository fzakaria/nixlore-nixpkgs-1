From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pytest-reraise: init at 2.1.2
Date: Thu, 22 May 2025 10:15:07 +0000
Message-ID: <409698.patch.dbc6b58ac452@nixpkgs.nixlore.dev>
In-Reply-To: <409698@nixpkgs.nixlore.dev>
References: <409698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409698/commits/dbc6b58ac45215a1ca03b8f13c04ad11d7611174
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/duckdb/default.nix         |  2 +
 .../python-modules/pytest-reraise/default.nix | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-reraise/default.nix

diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
index d71e4371707e..6c2ae02fe3b5 100644
--- a/pkgs/development/python-modules/duckdb/default.nix
+++ b/pkgs/development/python-modules/duckdb/default.nix
@@ -11,6 +11,7 @@
   psutil,
   pybind11,
   setuptools-scm,
+  pytest-reraise,
   pytestCheckHook,
 }:
 
@@ -61,6 +62,7 @@ buildPythonPackage rec {
     fsspec
     google-cloud-storage
     psutil
+    pytest-reraise
     pytestCheckHook
   ];
 
diff --git a/pkgs/development/python-modules/pytest-reraise/default.nix b/pkgs/development/python-modules/pytest-reraise/default.nix
new file mode 100644
index 000000000000..a55040017dd8
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-reraise/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest,
+  pytestCheckHook,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-reraise";
+  version = "2.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bjoluc";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-mgNKoZ+2sinArTZhSwhLxzBTb4QfiT1LWBs7w5MHXWA=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'poetry>=0.12' 'poetry-core>=1.0.0' \
+      --replace-fail 'poetry.masonry' 'poetry.core.masonry'
+  '';
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ pytest ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pytest_reraise" ];
+
+  meta = {
+    description = "Make multi-threaded pytest test cases fail when they should";
+    longDescription = ''
+      Make multi-threaded pytest test cases fail when they should
+    '';
+    homepage = "https://github.com/bjoluc/pytest-reraise";
+    changelog = "https://github.com/bjoluc/pytest-reraise/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cpcloud ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 946865d79763..0713e82081f3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14242,6 +14242,8 @@ self: super: with self; {
 
   pytest-repeat = callPackage ../development/python-modules/pytest-repeat { };
 
+  pytest-reraise = callPackage ../development/python-modules/pytest-reraise { };
+
   pytest-rerunfailures = callPackage ../development/python-modules/pytest-rerunfailures { };
 
   pytest-resource-path = callPackage ../development/python-modules/pytest-resource-path { };
