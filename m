From: "Alex Chapman" <alex@farfromthere.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python312Packages.crewai-tools: init at 0.14.0
Date: Thu, 28 Nov 2024 01:29:34 +0000
Message-ID: <359718.patch.a6f79bc60b27@nixpkgs.nixlore.dev>
In-Reply-To: <359718@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718/commits/a6f79bc60b2749f4340d34b8dc50710ac5fe0d3b
X-GitHub-Login: AJChapman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/crewai-tools/default.nix   | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/crewai-tools/default.nix

diff --git a/pkgs/development/python-modules/crewai-tools/default.nix b/pkgs/development/python-modules/crewai-tools/default.nix
new file mode 100644
index 000000000000..e4cecead1c8f
--- /dev/null
+++ b/pkgs/development/python-modules/crewai-tools/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  pydantic,
+  pytest,
+  lancedb,
+  openai,
+  chromadb,
+  pytube,
+  requests,
+  beautifulsoup4,
+  selenium,
+  docx2txt,
+  docker,
+  embedchain,
+}:
+
+buildPythonPackage {
+  pname = "crewai-tools";
+  version = "0.14.0";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "crewAIInc";
+    repo = "crewAI-tools";
+    # Note: There are no tagged releases yet so we just use the latest revision
+    rev = "03f77f0"; # "refs/tags/${version}";
+    hash = "sha256-sxb6nBVoTTOAOs11uwDbtgH9cJ7yc7gwqxhoftgdVMU=";
+  };
+
+  dependencies = [
+    pydantic
+    pytest
+    lancedb
+    openai
+    chromadb
+    pytube
+    requests
+    beautifulsoup4
+    selenium
+    docx2txt
+    docker
+    embedchain
+  ];
+
+  pythonRemoveDeps = [
+    # This is really only a development dependency
+    "pyright"
+  ];
+
+  build-system = [ hatchling ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "crewai[tools]" ];
+
+  meta = {
+    description = "Library for building tools for CrewAI, and a collection of pre-built tools.";
+    # Note: There are no releases yet so the closest thing to a download page is the github page
+    downloadPage = "https://github.com/crewAIInc/crewAI-tools";
+    homepage = "https://www.crewai.com/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ alexchapman ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 650719240f6d..5a778df0fce0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2684,6 +2684,8 @@ self: super: with self; {
 
   credstash = callPackage ../development/python-modules/credstash { };
 
+  crewai-tools = callPackage ../development/python-modules/crewai-tools { };
+
   criticality-score = callPackage ../development/python-modules/criticality-score { };
 
   crocoddyl = toPythonModule (pkgs.crocoddyl.override {
