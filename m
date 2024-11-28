From: "Alex Chapman" <alex@farfromthere.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python312Packages.agentops: init at 0.3.18
Date: Thu, 28 Nov 2024 01:29:28 +0000
Message-ID: <359718.patch.1d597d43aaa6@nixpkgs.nixlore.dev>
In-Reply-To: <359718@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718/commits/1d597d43aaa6f6df22ebae5e65b4ca18dc65e024
X-GitHub-Login: AJChapman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/agentops/default.nix       | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/agentops/default.nix

diff --git a/pkgs/development/python-modules/agentops/default.nix b/pkgs/development/python-modules/agentops/default.nix
new file mode 100644
index 000000000000..d427bcde4c16
--- /dev/null
+++ b/pkgs/development/python-modules/agentops/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  setuptools,
+  fetchFromGitHub,
+  pythonOlder,
+  gitUpdater,
+
+  # dependencies
+  requests,
+  psutil,
+  packaging,
+  termcolor,
+  pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "agentops";
+  version = "0.3.18";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "AgentOps-AI";
+    repo = "agentops";
+    rev = "refs/tags/${version}";
+    hash = "sha256-g3gKvCNGdeGyKCyTEG2Gss+lI5bGqkKftn8T4bB4c0c=";
+  };
+
+  dependencies = [
+    requests
+    psutil
+    packaging
+    termcolor
+    pyyaml
+  ];
+
+  pythonRelaxDeps = [
+    "psutil"
+    "packaging"
+  ];
+
+  build-system = [ setuptools ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "agentops" ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "AgentOps helps developers build, evaluate, and monitor AI agents.";
+    downloadPage = "https://github.com/AgentOps-AI/agentops/releases/tag/${version}";
+    homepage = "https://github.com/AgentOps-AI/agentops";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ alexchapman ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d639e153ca79..c5e5898dddf9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -123,6 +123,8 @@ self: super: with self; {
 
   agent-py = callPackage ../development/python-modules/agent-py { };
 
+  agentops = callPackage ../development/python-modules/agentops { };
+
   aggregate6 = callPackage ../development/python-modules/aggregate6 { };
 
   ago = callPackage ../development/python-modules/ago { };
