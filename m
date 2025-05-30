From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] submit50: init at 3.2.0
Date: Fri, 30 May 2025 17:52:48 +0000
Message-ID: <412429.patch.1607bc4319d1@nixpkgs.nixlore.dev>
In-Reply-To: <412429@nixpkgs.nixlore.dev>
References: <412429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412429/commits/1607bc4319d1e60ab9564118a7209963fbf8b408
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/su/submit50/package.nix | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/su/submit50/package.nix

diff --git a/pkgs/by-name/su/submit50/package.nix b/pkgs/by-name/su/submit50/package.nix
new file mode 100644
index 000000000000..652ab9e24f7b
--- /dev/null
+++ b/pkgs/by-name/su/submit50/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "submit50";
+  version = "3.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cs50";
+    repo = "submit50";
+    tag = "v${version}";
+    hash = "sha256-i1hO9P3FGamo4b733/U7d2fiWLdnTskrHM2BXxxDePc=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    lib50
+    packaging
+    pytz
+    requests
+    termcolor
+  ];
+
+  pythonImportsCheck = [ "submit50" ];
+
+  nativeCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  # no python tests
+
+  meta = {
+    description = "Tool for submitting student CS50 code";
+    homepage = "https://cs50.readthedocs.io/submit50/";
+    downloadPage = "https://github.com/cs50/submit50";
+    changelog = "https://github.com/cs50/submit50/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    mainProgram = "submit50";
+  };
+}
