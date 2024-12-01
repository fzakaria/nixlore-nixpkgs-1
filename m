From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.chonkie: init at 0.2.1.post1
Date: Sun, 01 Dec 2024 02:05:28 +0000
Message-ID: <360643.patch.8f93026e3490@nixpkgs.nixlore.dev>
In-Reply-To: <360643@nixpkgs.nixlore.dev>
References: <360643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360643/commits/8f93026e3490e7b6bc77fe0ad656bb05a8fc2578
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chonkie/default.nix        | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/chonkie/default.nix

diff --git a/pkgs/development/python-modules/chonkie/default.nix b/pkgs/development/python-modules/chonkie/default.nix
new file mode 100644
index 000000000000..48e6e5500577
--- /dev/null
+++ b/pkgs/development/python-modules/chonkie/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  autotiktokenizer,
+  numpy,
+  sentence-transformers,
+  model2vec,
+}:
+
+buildPythonPackage rec {
+  pname = "chonkie";
+  version = "0.2.1.post1";
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  src = fetchFromGitHub {
+    owner = "bhavnicksm";
+    repo = "chonkie";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-L5tNQkch7m68yEFTA3O424oIACvrGW6ELkHedkJkVxs=";
+  };
+
+  dependencies = [
+    autotiktokenizer
+    numpy
+    sentence-transformers
+    model2vec
+  ];
+
+  doCheck = false; # test requires internet
+
+  pythonImportsCheck = [ "chonkie" ];
+
+  meta = {
+    description = "No-nonsense RAG chunking library";
+    homepage = "https://github.com/konradhalas/dacite";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4f9ac032eba5..91ff2a41c5e9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2257,6 +2257,8 @@ self: super: with self; {
 
   chispa = callPackage ../development/python-modules/chispa { };
 
+  chonkie = callPackage ../development/python-modules/chonkie { };
+
   chroma-hnswlib = callPackage ../development/python-modules/chroma-hnswlib { };
 
   chromadb = callPackage ../development/python-modules/chromadb { };
