From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cli50: init at 8.0.1
Date: Sun, 25 May 2025 21:01:27 +0000
Message-ID: <410924.patch.56041b28d807@nixpkgs.nixlore.dev>
In-Reply-To: <410924@nixpkgs.nixlore.dev>
References: <410924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410924/commits/56041b28d807afc9eba79614b27bb4dd048e011d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/cl/cli50/package.nix | 48 +++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/cl/cli50/package.nix

diff --git a/pkgs/by-name/cl/cli50/package.nix b/pkgs/by-name/cl/cli50/package.nix
new file mode 100644
index 000000000000..08b849ae1fdc
--- /dev/null
+++ b/pkgs/by-name/cl/cli50/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "cli50";
+  version = "8.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cs50";
+    repo = "cli50";
+    tag = "v${version}";
+    hash = "sha256-0gu31NPql8pFPN4jFbPwYkQmF/rbrAai6EY1ZVfXLew=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    inflect
+    packaging
+    requests
+    tzlocal
+  ];
+
+  pythonImportsCheck = [ "cli50" ];
+
+  nativeCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  # no python tests
+
+  meta = {
+    description = "Mount directories into cs50/cli containers";
+    homepage = "https://cs50.readthedocs.io/cli50/";
+    downloadPage = "https://github.com/cs50/cli50";
+    changelog = "https://github.com/cs50/cli50/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    mainProgram = "cli50";
+  };
+}
