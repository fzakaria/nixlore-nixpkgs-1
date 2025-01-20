From: "Esteban Macanek" <75503218+EstebanMacanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wa-crypt-tools: init at 0.1.0
Date: Mon, 20 Jan 2025 19:16:36 +0000
Message-ID: <375361.patch.1bf1dfdbced3@nixpkgs.nixlore.dev>
In-Reply-To: <375361@nixpkgs.nixlore.dev>
References: <375361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375361/commits/1bf1dfdbced30f6ddabd543d06e83e65e3c38bbf
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wa-crypt-tools/package.nix | 47 ++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/wa/wa-crypt-tools/package.nix

diff --git a/pkgs/by-name/wa/wa-crypt-tools/package.nix b/pkgs/by-name/wa/wa-crypt-tools/package.nix
new file mode 100644
index 000000000000..659d7114d352
--- /dev/null
+++ b/pkgs/by-name/wa/wa-crypt-tools/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "wa-crypt-tools";
+  version = "0.1.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "ElDavoo";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-v5OrpYCajXNlfdTm569o8qw6REtPSUC9FLLwwDk+L/E=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  pythonRelaxDeps = [ "protobuf" ];
+
+  dependencies = with python3Packages; [
+    javaobj-py3
+    pycryptodomex
+    protobuf
+  ];
+
+  nativeCheckInputs = [ python3Packages.pytest ];
+
+  checkPhase = ''
+    runHook preCheck
+    pytest
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Manage WhatsApp .crypt12, .crypt14 and .crypt15 files.";
+    homepage = "https://github.com/ElDavoo/wa-crypt-tools";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ EstebanMacanek ];
+    platforms = lib.platforms.all;
+  };
+}
