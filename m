From: "Devin Droddy" <devin.droddy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.language-tool-python: init at 2.8.0
Date: Fri, 07 Feb 2025 14:21:04 +0000
Message-ID: <380099.patch.1bebfb87fa26@nixpkgs.nixlore.dev>
In-Reply-To: <380099@nixpkgs.nixlore.dev>
References: <380099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380099/commits/1bebfb87fa2617d0feb954489d9c6b4a93f5e2d1
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../language-tool-python/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/language-tool-python/default.nix

diff --git a/pkgs/development/python-modules/language-tool-python/default.nix b/pkgs/development/python-modules/language-tool-python/default.nix
new file mode 100644
index 000000000000..63d606a0dea1
--- /dev/null
+++ b/pkgs/development/python-modules/language-tool-python/default.nix
@@ -0,0 +1,37 @@
+{
+  python3,
+  fetchFromGitHub,
+  buildPythonPackage,
+  lib,
+}:
+buildPythonPackage rec {
+  pname = "language-tool-python";
+  version = "2.8.0";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jxmorris12";
+    repo = "language_tool_python";
+    tag = "${version}";
+    hash = "sha256-v82RCg2lE0/ETJTiMogrI09fZ28tq1jhzFhbC89kbTU=";
+  };
+
+  build-system = [ python3.pkgs.setuptools ];
+  dependencies = with python3.pkgs; [
+    requests
+    tqdm
+    psutil
+    toml
+    pip
+  ];
+
+  meta = {
+    description = "Free python grammar checker";
+    homepage = "https://github.com/jxmorris12/language_tool_python";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ justdeeevin ];
+    platforms = lib.platforms.all;
+    changelog = "https://github.com/jxmorris12/language_tool_python/releases/tag/${version}";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7e557091f1da..73dc59352744 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7185,6 +7185,8 @@ self: super: with self; {
 
   language-tags = callPackage ../development/python-modules/language-tags { };
 
+  language-tool-python = callPackage ../development/python-modules/language-tool-python { };
+
   lanms-neo = callPackage ../development/python-modules/lanms-neo { };
 
   lark = callPackage ../development/python-modules/lark { };
