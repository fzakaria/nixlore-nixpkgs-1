From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.lancedb: init at 0.3.3
Date: Sat, 11 Nov 2023 12:00:12 +0000
Message-ID: <266845.patch.a383848a439a@nixpkgs.nixlore.dev>
In-Reply-To: <266845@nixpkgs.nixlore.dev>
References: <266845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266845/commits/a383848a439a04f7608c86c8a88d92f69b3467a1
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lancedb/default.nix        | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/lancedb/default.nix

diff --git a/pkgs/development/python-modules/lancedb/default.nix b/pkgs/development/python-modules/lancedb/default.nix
new file mode 100644
index 000000000000..d25cbe33972d
--- /dev/null
+++ b/pkgs/development/python-modules/lancedb/default.nix
@@ -0,0 +1,61 @@
+{ buildPythonPackage
+, aiohttp
+, attrs
+, cachetools
+, click
+, deprecation
+, fetchPypi
+, lib
+, overrides
+, pydantic
+, pylance
+, pythonRelaxDepsHook
+, pyyaml
+, requests
+, retry
+, semver
+, setuptools
+, tqdm
+}:
+
+buildPythonPackage rec {
+  pname = "lancedb";
+  version = "0.3.3";
+
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-jYqcKxBxVO5X9vdZV9IVcZogTNZMnvvnCV6vQbQ8Kik=";
+  };
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+    setuptools
+  ];
+
+  pythonRemoveDeps = [ "ratelimiter" ];
+
+  propagatedBuildInputs = [
+    aiohttp
+    attrs
+    cachetools
+    click
+    deprecation
+    overrides
+    pydantic
+    pylance
+    pyyaml
+    requests
+    retry
+    semver
+    tqdm
+  ];
+
+  meta = {
+    description = "Serverless vector database";
+    homepage = "https://lancedb.github.io/lancedb/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ elohmeier ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a043e8183925..14e0541df0da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6012,6 +6012,8 @@ self: super: with self; {
 
   lakeside = callPackage ../development/python-modules/lakeside { };
 
+  lancedb = callPackage ../development/python-modules/lancedb { };
+
   langchain = callPackage ../development/python-modules/langchain { };
 
   langchainplus-sdk = callPackage ../development/python-modules/langchainplus-sdk { };
