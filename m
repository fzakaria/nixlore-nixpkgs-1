From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.jina: init at 3.25.1
Date: Tue, 04 Jun 2024 15:49:53 +0000
Message-ID: <317230.patch.1c9927a9338a@nixpkgs.nixlore.dev>
In-Reply-To: <317230@nixpkgs.nixlore.dev>
References: <317230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317230/commits/1c9927a9338a44f3774a2bdde2e2eebd5c38cd07
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jina/default.nix           | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/jina/default.nix

diff --git a/pkgs/development/python-modules/jina/default.nix b/pkgs/development/python-modules/jina/default.nix
new file mode 100644
index 000000000000..d06bcaf4080b
--- /dev/null
+++ b/pkgs/development/python-modules/jina/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "jina";
+  version = "3.25.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-lb7nEZu0Wd7hUnkfuZdPbuy0vJ0kONZ1S1z1ZccF5gE=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  meta = with lib; {
+    description = "Multimodal AI services & pipelines with cloud-native stack";
+    homepage = "https://github.com/jina-ai/jina";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7ad508030309..53cd43eb4410 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6074,6 +6074,8 @@ self: super: with self; {
 
   jieba = callPackage ../development/python-modules/jieba { };
 
+  jina = callPackage ../development/python-modules/jina { };
+
   jinja2 = callPackage ../development/python-modules/jinja2 { };
 
   jinja2-ansible-filters = callPackage ../development/python-modules/jinja2-ansible-filters { };
