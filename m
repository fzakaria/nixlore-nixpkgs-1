From: "Tyler Hardin" <th020394@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pyluach: init at 2.2.0
Date: Wed, 05 Mar 2025 21:12:30 +0000
Message-ID: <387403.patch.b52c9f78925d@nixpkgs.nixlore.dev>
In-Reply-To: <387403@nixpkgs.nixlore.dev>
References: <387403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387403/commits/b52c9f78925dfe5f2e336a8deb9b521c5823ca66
X-GitHub-Login: Tyler-Hardin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyluach/default.nix        | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyluach/default.nix

diff --git a/pkgs/development/python-modules/pyluach/default.nix b/pkgs/development/python-modules/pyluach/default.nix
new file mode 100644
index 000000000000..0ec4d77b450b
--- /dev/null
+++ b/pkgs/development/python-modules/pyluach/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+
+  pytestCheckHook,
+  beautifulsoup4,
+}:
+
+buildPythonPackage rec {
+  pname = "pyluach";
+  version = "2.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simlist";
+    repo = "pyluach";
+    tag = "v${version}";
+    hash = "sha256-1DmxZsqpRgYaGEiyan6peRwOgQcZ8uuB0nKvRafaCJs=";
+  };
+
+  build-system = [ flit-core ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [ beautifulsoup4 ];
+
+  pythonImportsCheck = [ "pyluach" ];
+
+  meta = with lib; {
+    description = "Library for dealing with Hebrew (Jewish) calendar dates.";
+    homepage = "https://github.com/simlist/pyluach";
+    license = licenses.mit;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = [ maintainers.thardin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb3c475b3e0a..4c12435e17a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11173,6 +11173,8 @@ self: super: with self; {
 
   pkuseg = callPackage ../development/python-modules/pkuseg { };
 
+  pyluach = callPackage ../development/python-modules/pyluach { };
+
   plac = callPackage ../development/python-modules/plac { };
 
   plaid-python = callPackage ../development/python-modules/plaid-python { };
