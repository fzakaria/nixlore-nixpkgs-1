From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] llama-index: init at 0.9.13
Date: Thu, 14 Dec 2023 04:30:25 +0000
Message-ID: <274139.patch.ea36a427ea48@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139/commits/ea36a427ea482fe63ac5d51f68ac252f704d2e43
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama_index/default.nix    | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/llama_index/default.nix

diff --git a/pkgs/development/python-modules/llama_index/default.nix b/pkgs/development/python-modules/llama_index/default.nix
new file mode 100644
index 000000000000..151388e0b556
--- /dev/null
+++ b/pkgs/development/python-modules/llama_index/default.nix
@@ -0,0 +1,54 @@
+{ lib, stdenv, buildPythonPackage, pythonOlder, fetchFromGitHub, setuptools
+, poetry-core, pydantic, dataclasses-json, httpx, tiktoken
+, openai, deprecated, tenacity, numpy, beautifulsoup4, pandas, fsspec
+, nest-asyncio, sqlalchemy }:
+
+buildPythonPackage rec {
+  pname = "llama-index";
+  version = "0.9.13";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "run-llama";
+    repo = "llama_index";
+    rev = "v${version}";
+    hash = "sha256-sXG9yhls3zPHGYCSCJMDp4T02O4kCDp7pr40aWEplt8=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "bs4" "beautifulsoup4"
+  '';
+
+  nativeBuildInputs = [ setuptools poetry-core ];
+
+  propagatedBuildInputs = [
+    pydantic
+    dataclasses-json
+    httpx
+    tiktoken
+    openai
+    deprecated
+    tenacity
+    numpy
+    beautifulsoup4
+    pandas
+    fsspec
+    nest-asyncio
+    sqlalchemy
+  ];
+
+  # skip checks as llama_index requires network connection on initial import
+
+  meta = with lib; {
+    changelog =
+      "https://github.com/run-llama/llama_index/releases/tag/${version}";
+    description =
+      "LlamaIndex (formerly GPT Index) is a data framework for your LLM applications";
+    homepage = "https://github.com/run-llama/llama_index";
+    license = licenses.mit;
+    maintainers = with maintainers; [ techknowlogick ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d43f18dfe5b4..a75d6359ee42 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8440,6 +8440,8 @@ self: super: with self; {
 
   pandas-ta = callPackage ../development/python-modules/pandas-ta { };
 
+  llama_index = callPackage ../development/python-modules/llama_index { };
+
   ccxt = callPackage ../development/python-modules/ccxt { };
 
   pycoingecko = callPackage ../development/python-modules/pycoingecko { };
