From: "paretoOptimalDev" <pareto.optimal@mailfence.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.llama-index: init at 0.9.13
Date: Sun, 10 Dec 2023 02:37:26 +0000
Message-ID: <273251.patch.9ad97e59cda4@nixpkgs.nixlore.dev>
In-Reply-To: <273251@nixpkgs.nixlore.dev>
References: <273251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273251/commits/9ad97e59cda45eadc9cb9f5ce79b4513f3ab2494
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index/default.nix    | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/llama-index/default.nix

diff --git a/pkgs/development/python-modules/llama-index/default.nix b/pkgs/development/python-modules/llama-index/default.nix
new file mode 100644
index 000000000000..811cd167d9a8
--- /dev/null
+++ b/pkgs/development/python-modules/llama-index/default.nix
@@ -0,0 +1,65 @@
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
+  src = fetchFromGitHub {
+    owner = "run-llama";
+    repo = "llama_index";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-sXG9yhls3zPHGYCSCJMDp4T02O4kCDp7pr40aWEplt8=";
+  };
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
+
+  meta = with lib; {
+    description = "LlamaIndex (formerly GPT Index) is a data framework for your LLM applications ";
+    homepage = "https://github.com/run-llama/llama_index";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+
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
