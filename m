From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jinjax: init at 0.48
Date: Sun, 23 Feb 2025 04:09:46 +0000
Message-ID: <384432.patch.10d234fd2349@nixpkgs.nixlore.dev>
In-Reply-To: <384432@nixpkgs.nixlore.dev>
References: <384432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384432/commits/10d234fd23496eb010a169e15008be3bc0a64ba3
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/jinjax/default.nix         | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/jinjax/default.nix

diff --git a/pkgs/development/python-modules/jinjax/default.nix b/pkgs/development/python-modules/jinjax/default.nix
new file mode 100644
index 000000000000..e15650c4ef2d
--- /dev/null
+++ b/pkgs/development/python-modules/jinjax/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  jinja2,
+  markupsafe,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "jinjax";
+  version = "0.48";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jpsca";
+    repo = "jinjax";
+    tag = version;
+    hash = "sha256-NPq9LLfAGWcT7yejrMUh9x/Ho84sTGz3Www6dyTchoU=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    jinja2
+    markupsafe
+  ];
+
+  pythonImportsCheck = [ "jinjax" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Server-Side Components with Jinja";
+    homepage = "https://github.com/jpsca/jinjax";
+    changelog = "https://github.com/jpsca/jinjax/releases/tag/${version}/CHANGELOG.md";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 41bf5177dce9..5ef5a49f52ec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6731,6 +6731,8 @@ self: super: with self; {
 
   jieba = callPackage ../development/python-modules/jieba { };
 
+  jinjax = callPackage ../development/python-modules/jinjax { };
+
   jinja2 = callPackage ../development/python-modules/jinja2 { };
 
   jinja2-ansible-filters = callPackage ../development/python-modules/jinja2-ansible-filters { };
