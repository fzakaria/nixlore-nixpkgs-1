From: "Theodore Ehrenborg" <theodore.ehrenborg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inspect-ai: init at 0.3.17
Date: Sun, 21 Jul 2024 12:55:16 +0000
Message-ID: <328903.patch.27113b2cd8f0@nixpkgs.nixlore.dev>
In-Reply-To: <328903@nixpkgs.nixlore.dev>
References: <328903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328903/commits/27113b2cd8f08447c51035117199bd35f102ed4a
X-GitHub-Login: TheodoreEhrenborg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../python-modules/inspect-ai/default.nix     | 80 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 88 insertions(+)
 create mode 100644 pkgs/development/python-modules/inspect-ai/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1e3ee0931840..4e6f411afe86 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19976,6 +19976,12 @@
     githubId = 71843723;
     keys = [ { fingerprint = "EEFB CC3A C529 CFD1 943D  A75C BDD5 7BE9 9D55 5965"; } ];
   };
+  theodoreehrenborg = {
+    name = "Theodore Ehrenborg";
+    email = "theodore.ehrenborg@gmail.com";
+    github = "TheodoreEhrenborg";
+    githubId = 46494248;
+  };
   therealansh = {
     email = "tyagiansh23@gmail.com";
     github = "therealansh";
diff --git a/pkgs/development/python-modules/inspect-ai/default.nix b/pkgs/development/python-modules/inspect-ai/default.nix
new file mode 100644
index 000000000000..268a43937a0e
--- /dev/null
+++ b/pkgs/development/python-modules/inspect-ai/default.nix
@@ -0,0 +1,80 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, aiofiles
+, beautifulsoup4
+, click
+, debugpy
+, docstring-parser
+, fsspec
+, httpx
+, json-stream
+, jsonlines
+, nest-asyncio
+, numpy
+, platformdirs
+, psutil
+, pydantic
+, python-dotenv
+, pyyaml
+, rich
+, s3fs
+, semver
+, setuptools
+, setuptools_scm
+, shortuuid
+, tenacity
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "inspect_ai";
+  version = "0.3.17";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-lxiUXRyyRq3QtBdMgskCg9Ex3vsNgg7BIH82SRuKrnA=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools_scm
+  ];
+
+  propagatedBuildInputs = [
+    aiofiles
+    beautifulsoup4
+    click
+    debugpy
+    docstring-parser
+    fsspec
+    httpx
+    json-stream
+    jsonlines
+    nest-asyncio
+    numpy
+    platformdirs
+    psutil
+    pydantic
+    python-dotenv
+    pyyaml
+    rich
+    s3fs
+    semver
+    shortuuid
+    tenacity
+    typing-extensions
+  ];
+
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://inspect.ai-safety-institute.org.uk/";
+    changelog = "https://github.com/UKGovernmentBEIS/inspect_ai/blob/main/CHANGELOG.md";
+    description = "A framework for large language model evaluations";
+    license = licenses.mit;
+    maintainers = with maintainers; [ theodoreehrenborg ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 983d0d25bb97..a8cc212a2403 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5913,6 +5913,8 @@ self: super: with self; {
 
   insightface = callPackage ../development/python-modules/insightface { };
 
+  inspect-ai = callPackage ../development/python-modules/inspect-ai { };
+
   installer = callPackage ../development/python-modules/installer { };
 
   insteon-frontend-home-assistant = callPackage ../development/python-modules/insteon-frontend-home-assistant { };
