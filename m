From: "Wolf Mermelstein" <wolf@404wolf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpt-cli: init at 0.3.2
Date: Fri, 07 Feb 2025 05:01:43 +0000
Message-ID: <379989.patch.49e018f37847@nixpkgs.nixlore.dev>
In-Reply-To: <379989@nixpkgs.nixlore.dev>
References: <379989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379989/commits/49e018f37847afdc379b9c86e589fe4a0521cd97
X-GitHub-Login: 404Wolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpt-cli/package.nix | 59 +++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/gp/gpt-cli/package.nix

diff --git a/pkgs/by-name/gp/gpt-cli/package.nix b/pkgs/by-name/gp/gpt-cli/package.nix
new file mode 100644
index 000000000000..427587502ff0
--- /dev/null
+++ b/pkgs/by-name/gp/gpt-cli/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  stdenv,
+  python3,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "gpt-cli";
+  version = "0.3.2";
+  format = "pyproject";
+
+  SHELL = "${stdenv.shell}";
+
+  src = fetchFromGitHub {
+    owner = "kharvd";
+    repo = "gpt-cli";
+    tag = "v${version}";
+    hash = "sha256-Zmqhdh+XMvJ3bhW+qkQOJT3nf+8luv7aJGW6xJSPuns=";
+  };
+
+  pythonRelaxDeps = [
+    "anthropic"
+    "black"
+    "google-generativeai"
+    "openai"
+    "pydantic"
+    "attrs"
+  ];
+
+  build-system = with python3.pkgs; [
+    pip
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3.pkgs; [
+    anthropic
+    attrs
+    black
+    cohere
+    google-generativeai
+    openai
+    prompt-toolkit
+    pytest
+    pyyaml
+    rich
+    typing-extensions
+    pydantic
+  ];
+
+  meta = {
+    description = "Command-line interface for ChatGPT, Claude and Bard";
+    homepage = "https://github.com/kharvd/gpt-cli";
+    changelog = "https://github.com/kharvd/gpt-cli/releases/tag/v${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ _404wolf ];
+  };
+}
