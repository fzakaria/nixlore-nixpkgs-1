From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.firecrawl-py: init at 1.5.0
Date: Thu, 20 Feb 2025 16:49:02 +0000
Message-ID: <383698.patch.be1bd24fa8dc@nixpkgs.nixlore.dev>
In-Reply-To: <383698@nixpkgs.nixlore.dev>
References: <383698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383698/commits/be1bd24fa8dca56c6cb745a3ddb62690d9344617
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/firecrawl-py/default.nix   | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/firecrawl-py/default.nix

diff --git a/pkgs/development/python-modules/firecrawl-py/default.nix b/pkgs/development/python-modules/firecrawl-py/default.nix
new file mode 100644
index 000000000000..e1c9f7aec936
--- /dev/null
+++ b/pkgs/development/python-modules/firecrawl-py/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  nest-asyncio,
+  pydantic,
+  python-dotenv,
+  requests,
+  websockets,
+}:
+
+buildPythonPackage rec {
+  pname = "firecrawl-py";
+  version = "1.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mendableai";
+    repo = "firecrawl";
+    tag = "v${version}";
+    hash = "sha256-6reo89L/f50pNdMEm1nknEotoCyZFO/RBu3ldNUQkhk=";
+  };
+
+  sourceRoot = "${src.name}/apps/python-sdk";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    nest-asyncio
+    pydantic
+    python-dotenv
+    requests
+    websockets
+  ];
+
+  # No tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "firecrawl" ];
+
+  meta = {
+    description = "Turn entire websites into LLM-ready markdown or structured data. Scrape, crawl and extract with a single API";
+    homepage = "https://firecrawl.dev";
+    changelog = "https://github.com/mendableai/firecrawl/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9612f532197d..ed176858c674 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4668,6 +4668,8 @@ self: super: with self; {
 
   firebase-admin = callPackage ../development/python-modules/firebase-admin { };
 
+  firecrawl-py = callPackage ../development/python-modules/firecrawl-py { };
+
   fireflyalgorithm = callPackage ../development/python-modules/fireflyalgorithm { };
 
   firetv = callPackage ../development/python-modules/firetv { };
