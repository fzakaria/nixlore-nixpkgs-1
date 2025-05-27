From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] render50: init at 9.2.7
Date: Tue, 27 May 2025 04:23:22 +0000
Message-ID: <411292.patch.f81f12278b46@nixpkgs.nixlore.dev>
In-Reply-To: <411292@nixpkgs.nixlore.dev>
References: <411292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411292/commits/f81f12278b467f4b19c9e2bb91589ad2939e6a06
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/re/render50/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/re/render50/package.nix

diff --git a/pkgs/by-name/re/render50/package.nix b/pkgs/by-name/re/render50/package.nix
new file mode 100644
index 000000000000..132d1a76af3e
--- /dev/null
+++ b/pkgs/by-name/re/render50/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  fetchpatch2,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "render50";
+  version = "9.2.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cs50";
+    repo = "render50";
+    tag = "v${version}";
+    hash = "sha256-ZCSd1Y7PPVkMQWkEgcaqh3Ypy8OrWxI9iM2HMVT/VeA=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    backports-shutil-which
+    braceexpand
+    beautifulsoup4
+    natsort
+    pygments
+    pypdf
+    requests
+    six
+    termcolor
+    weasyprint
+  ];
+
+  nativeCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  # no pytest checks
+
+  meta = {
+    description = "Generate syntax-highlighted PDFs of source code";
+    homepage = "https://cs50.readthedocs.io/render50/";
+    downloadPage = "https://github.com/cs50/render50";
+    changelog = "https://github.com/cs50/render50/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    mainProgram = "render50";
+  };
+}
