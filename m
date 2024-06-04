From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.jina: init at 3.25.1
Date: Tue, 04 Jun 2024 21:36:25 +0000
Message-ID: <317305.patch.6e7ffdb3ab09@nixpkgs.nixlore.dev>
In-Reply-To: <317305@nixpkgs.nixlore.dev>
References: <317305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317305/commits/6e7ffdb3ab0951007c0ed11b0a50694784b3bf40
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jina/default.nix           | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/jina/default.nix

diff --git a/pkgs/development/python-modules/jina/default.nix b/pkgs/development/python-modules/jina/default.nix
new file mode 100644
index 000000000000..ec03f5eacffa
--- /dev/null
+++ b/pkgs/development/python-modules/jina/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "jina";
+  version = "3.25.1";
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
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Multimodal AI services & pipelines with cloud-native stack";
+    homepage = "https://github.com/jina-ai/jina";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0d8bbe633468..e4bd1650d431 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6088,6 +6088,8 @@ self: super: with self; {
 
   jieba = callPackage ../development/python-modules/jieba { };
 
+  jina = callPackage ../development/python-modules/jina { };
+
   jinja2 = callPackage ../development/python-modules/jinja2 { };
 
   jinja2-ansible-filters = callPackage ../development/python-modules/jinja2-ansible-filters { };
