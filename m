From: "Devin Droddy" <devin.droddy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] textlsp: init at 0.3.2
Date: Fri, 07 Feb 2025 14:21:05 +0000
Message-ID: <380099.patch.d186b22eed7f@nixpkgs.nixlore.dev>
In-Reply-To: <380099@nixpkgs.nixlore.dev>
References: <380099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380099/commits/d186b22eed7fe754bb396dc0f9d5c7ff9c5957e1
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/textlsp/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/te/textlsp/package.nix

diff --git a/pkgs/by-name/te/textlsp/package.nix b/pkgs/by-name/te/textlsp/package.nix
new file mode 100644
index 000000000000..24abaca86ef8
--- /dev/null
+++ b/pkgs/by-name/te/textlsp/package.nix
@@ -0,0 +1,40 @@
+{
+  python3,
+  fetchFromGitHub,
+  lib,
+}:
+python3.pkgs.buildPythonApplication rec {
+  pname = "textlsp";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "hangyav";
+    repo = "textLSP";
+    tag = "v${version}";
+    hash = "sha256-Z1ozkS6zo/h0j0AU5K+Ri/ml8KqCjdEcQKpFtNER4Hk=";
+  };
+
+  build-system = [ python3.pkgs.setuptools ];
+  dependencies = with python3.pkgs; [
+    pygls
+    lsprotocol
+    language-tool-python
+    tree-sitter_0_21
+    gitpython
+    appdirs
+    openai
+    sortedcontainers
+    langdetect
+    ollama
+  ];
+
+  meta = {
+    description = "Language server for text spell and grammar check with various tools";
+    homepage = "https://github.com/hangyav/textLSP/tree/main";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ justdeeevin ];
+    mainProgram = "textlsp";
+    changelog = "https://github.com/hangyav/textLSP/releases/tag/v${version}";
+    platforms = lib.platforms.all;
+  };
+}
