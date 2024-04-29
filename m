From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/45] python3Packages.artifacts: init at 20230928
Date: Mon, 29 Apr 2024 12:59:22 +0000
Message-ID: <307751.patch.7762015a96b2@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/7762015a96b2f181bfbf20d45fe6782c3f64e9c2
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/artifacts/default.nix      | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/artifacts/default.nix

diff --git a/pkgs/development/python-modules/artifacts/default.nix b/pkgs/development/python-modules/artifacts/default.nix
new file mode 100644
index 000000000000..418a9c6d476a
--- /dev/null
+++ b/pkgs/development/python-modules/artifacts/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pip,
+  pythonOlder,
+  pyyaml,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "artifacts";
+  version = "20230928";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-uRjyl35Xl+BuTfERNRumsm2LdEag62TuxrLz+n3xy48=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pip
+    pyyaml
+  ];
+
+  disabled = pythonOlder "3.8";
+
+  pythonImportsCheck = [ pname ];
+
+  meta = with lib; {
+    changelog = "https://github.com/ForensicArtifacts/artifacts/releases/tag/${version}";
+    description = "A free, community-sourced, machine-readable knowledge base of forensic artifacts that the world can use both as an information source and within other tools.";
+    homepage = "https://github.com/ForensicArtifacts/artifacts";
+    downloadPage = "https://github.com/ForensicArtifacts/artifacts/releases";
+    license = licenses.asl20;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dadb64762147..62d25d96da2d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -769,6 +769,8 @@ self: super: with self; {
 
   art = callPackage ../development/python-modules/art { };
 
+  artifacts = callPackage ../development/python-modules/artifacts { };
+
   arviz = callPackage ../development/python-modules/arviz { };
 
   arxiv2bib = callPackage ../development/python-modules/arxiv2bib { };
