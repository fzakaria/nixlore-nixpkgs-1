From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] xonsh.xontribs.xontrib-abbrevs: init at 0.1.0
Date: Thu, 13 Feb 2025 22:05:29 +0000
Message-ID: <381874.patch.e23facf8739d@nixpkgs.nixlore.dev>
In-Reply-To: <381874@nixpkgs.nixlore.dev>
References: <381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381874/commits/e23facf8739d9738c6904e0475b08ef735714bb5
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xonsh/xontribs/default.nix    |  1 +
 .../xontribs/xontrib-abbrevs/default.nix      | 58 +++++++++++++++++++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix

diff --git a/pkgs/by-name/xo/xonsh/xontribs/default.nix b/pkgs/by-name/xo/xonsh/xontribs/default.nix
index db2719a2b8b8..c40e2c67412c 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/default.nix
@@ -3,4 +3,5 @@
 }:
 {
   xonsh-direnv = callPackage ./xonsh-direnv { };
+  xontrib-abbrevs = callPackage ./xontrib-abbrevs { };
 }
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix
new file mode 100644
index 000000000000..d276a84fbf9c
--- /dev/null
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+  setuptools-scm,
+  poetry-core,
+  prompt-toolkit,
+  writableTmpDirAsHomeHook,
+  pytestCheckHook,
+  xonsh,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "xontrib-abbrevs";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "xonsh";
+    repo = "xontrib-abbrevs";
+    tag = "v${version}";
+    hash = "sha256-JxH5b2ey99tvHXSUreU5r6fS8nko4RrS/1c8psNbJNc=";
+  };
+
+  prePatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"xonsh>=0.17", ' ""
+  '';
+
+  build-system = [
+    setuptools
+    setuptools-scm
+    poetry-core
+  ];
+
+  dependencies = [
+    prompt-toolkit
+  ];
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    pytestCheckHook
+    xonsh
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command abbreviations for Xonsh";
+    homepage = "https://github.com/xonsh/xontrib-abbrevs";
+    changelog = "https://github.com/xonsh/xontrib-apprevs/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ greg ];
+  };
+}
