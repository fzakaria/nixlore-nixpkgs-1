From: "paretoOptimalDev" <pareto.optimal@mailfence.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.llama-index: init at 0.9.13
Date: Sun, 10 Dec 2023 02:50:03 +0000
Message-ID: <273256.patch.0b700ab8cee4@nixpkgs.nixlore.dev>
In-Reply-To: <273256@nixpkgs.nixlore.dev>
References: <273256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273256/commits/0b700ab8cee42128ba6f6c519343c51bcd7a0595
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index/default.nix    | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/llama-index/default.nix

diff --git a/pkgs/development/python-modules/llama-index/default.nix b/pkgs/development/python-modules/llama-index/default.nix
new file mode 100644
index 000000000000..e3405b880a9a
--- /dev/null
+++ b/pkgs/development/python-modules/llama-index/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+, python
+, pydantic
+, dataclasses-json
+, httpx
+, openai
+, deprecated
+, tenacity
+, numpy
+, beautifulsoup4
+, pandas
+, fsspec
+, nest-asyncio
+, sqlalchemy
+, transformers
+, torch
+, nltk
+, aiostream
+}:
+
+buildPythonPackage rec {
+  pname = "llama-index";
+  version = "0.9.13";
+  format = "pyproject";
+
+  nativeBuildInputs = [ python.pkgs.poetry-core ];
+
+  propagatedBuildInputs = [
+    pydantic
+    dataclasses-json
+    httpx
+    openai
+    deprecated
+    tenacity
+    numpy
+    beautifulsoup4
+    pandas
+    fsspec
+    nest-asyncio
+    sqlalchemy
+    transformers
+    torch
+    nltk
+    aiostream
+  ];
+  src = fetchFromGitHub {
+    owner = "run-llama";
+    repo = "llama_index";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-sXG9yhls3zPHGYCSCJMDp4T02O4kCDp7pr40aWEplt8=";
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f8285d98963..52e3b1a976dd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6477,6 +6477,8 @@ self: super: with self; {
 
   lizard = callPackage ../development/python-modules/lizard { };
 
+  llama-index = callPackage ../development/python-modules/llama-index { };
+
   llfuse = callPackage ../development/python-modules/llfuse {
     inherit (pkgs) fuse;
   };
