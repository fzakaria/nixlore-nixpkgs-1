From: "Jakuzure Nonon" <shin@posteo.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subs2cia: init at 0.5
Date: Fri, 27 Jun 2025 12:53:28 +0000
Message-ID: <420520.patch.29cfe79d5604@nixpkgs.nixlore.dev>
In-Reply-To: <420520@nixpkgs.nixlore.dev>
References: <420520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420520/commits/29cfe79d560448a4471231f8a45582680233eb9b
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subs2cia/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/su/subs2cia/package.nix

diff --git a/pkgs/by-name/su/subs2cia/package.nix b/pkgs/by-name/su/subs2cia/package.nix
new file mode 100644
index 000000000000..5494e148c35c
--- /dev/null
+++ b/pkgs/by-name/su/subs2cia/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "subs2cia";
+  version = "0.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dxing97";
+    repo = "subs2cia";
+    tag = "v${version}";
+    hash = "sha256-ZlWoxmrz7WDn46c7KXEqcfqS47z+LhVSNKZbwb5iMOg=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-h";
+
+  dependencies = with python3Packages; [
+    ffmpeg-python
+    pycountry
+    pysubs2
+    tqdm
+    pandas
+    gevent
+    colorlog
+  ];
+
+  meta = {
+    description = "Extract subtitled dialogue from audiovisual media for use in language acquisition";
+    homepage = "https://github.com/dxing97/subs2cia";
+    license = lib.licenses.mit;
+    mainProgram = "subs2cia";
+    maintainers = with lib.maintainers; [ jakuzure ];
+  };
+}
