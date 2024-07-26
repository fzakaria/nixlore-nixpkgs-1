From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.kaleido: init at 0.2.1
Date: Fri, 26 Jul 2024 05:32:01 +0000
Message-ID: <330071.patch.fceea996df7c@nixpkgs.nixlore.dev>
In-Reply-To: <330071@nixpkgs.nixlore.dev>
References: <330071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330071/commits/fceea996df7c2bf48481b6b3babf658a3b2c8a7e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kaleido/default.nix        | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/kaleido/default.nix

diff --git a/pkgs/development/python-modules/kaleido/default.nix b/pkgs/development/python-modules/kaleido/default.nix
new file mode 100644
index 000000000000..4cf8ef04da1c
--- /dev/null
+++ b/pkgs/development/python-modules/kaleido/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "kaleido";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "plotly";
+    repo = "Kaleido";
+    rev = "refs/tags/v${version}.post1";
+    hash = "sha256-D9ttX1EefoM9KN6kdXqk/SgGCKE1vv8ayxbl8A1rJHg=";
+  };
+
+  sourceRoot = "${src.name}/repos/kaleido/py";
+
+  postPatch = ''
+    # this file is ignored on the repository, but required to build
+    echo "__version__ = '${version}'" > kaleido/_version.py
+  '';
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [
+    "kaleido"
+    "kaleido.scopes"
+  ];
+
+  doCheck = false; # requires network to fetch data
+
+  meta = {
+    description = "Fast static image export for web-based visualization libraries with zero dependencies";
+    homepage = "https://github.com/plotly/Kaleido";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7c5ac7cbb3fc..bc0326033432 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6494,6 +6494,8 @@ self: super: with self; {
 
   kaldi-active-grammar = callPackage ../development/python-modules/kaldi-active-grammar { };
 
+  kaleido =  callPackage ../development/python-modules/kaleido { };
+
   kanidm = callPackage ../development/python-modules/kanidm { };
 
   kaptan = callPackage ../development/python-modules/kaptan { };
