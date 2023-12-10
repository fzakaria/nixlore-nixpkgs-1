From: "paretoOptimalDev" <pareto.optimal@mailfence.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.memgpt: init at 0.2.6
Date: Sun, 10 Dec 2023 02:50:04 +0000
Message-ID: <273256.patch.6ac5d7ac8e61@nixpkgs.nixlore.dev>
In-Reply-To: <273256@nixpkgs.nixlore.dev>
References: <273256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273256/commits/6ac5d7ac8e613a7a0c13bfe5dbe09681f5a7f40b
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/memgpt/default.nix         | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/memgpt/default.nix

diff --git a/pkgs/development/python-modules/memgpt/default.nix b/pkgs/development/python-modules/memgpt/default.nix
new file mode 100644
index 000000000000..5fba8a822414
--- /dev/null
+++ b/pkgs/development/python-modules/memgpt/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, python
+, questionary
+, typer
+, rich
+, prettytable
+, colorama
+, demjson3
+, pytz
+, tiktoken
+, pyyaml
+, docstring-parser
+, python-box
+, llama-index
+}:
+
+buildPythonPackage rec {
+  pname = "memgpt";
+  version = "0.2.6";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "cpacker";
+    repo = "MemGPT";
+    rev = "refs/tags/${version}";
+    hash = "sha256-/6gCeAYprhKG46ZAXWOfmwMw0z+lA2u6+e8eRNIRA2E=";
+  };
+
+  # True if tests
+  doCheck = false;
+  nativeBuildInputs = [ python.pkgs.poetry-core ];
+
+  propagatedBuildInputs = with python.pkgs; [
+    questionary
+    typer
+    rich
+    prettytable
+    colorama
+    demjson3
+    pytz
+    tiktoken
+    pyyaml
+    docstring-parser
+    python-box
+    llama-index
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 944bc767dd1c..8058c429f862 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33945,6 +33945,8 @@ with pkgs;
 
   memento = libsForQt5.callPackage ../applications/video/memento { };
 
+  memgpt = with python3Packages; toPythonApplication memgpt;
+
   mm = callPackage ../applications/networking/instant-messengers/mm { };
 
   mm-common = callPackage ../development/libraries/mm-common { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 52e3b1a976dd..32f8a604dd4e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6842,6 +6842,8 @@ self: super: with self; {
 
   memestra = callPackage ../development/python-modules/memestra { };
 
+  memgpt = callPackage ../development/python-modules/memgpt { };
+
   memory-allocator = callPackage ../development/python-modules/memory-allocator { };
 
   memory-profiler = callPackage ../development/python-modules/memory-profiler { };
