From: "Golbinex" <2061409-Golbinex@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imapwatcher: init at 1.0.1
Date: Tue, 06 May 2025 17:39:48 +0000
Message-ID: <404694.patch.8878ab785aa5@nixpkgs.nixlore.dev>
In-Reply-To: <404694@nixpkgs.nixlore.dev>
References: <404694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404694/commits/8878ab785aa552ba2e7bec18529c07cc8faa4735
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapwatcher/beforeMain.py |  8 ++++
 pkgs/by-name/im/imapwatcher/package.nix   | 46 +++++++++++++++++++++++
 pkgs/by-name/im/imapwatcher/setup.py      | 12 ++++++
 3 files changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/im/imapwatcher/beforeMain.py
 create mode 100755 pkgs/by-name/im/imapwatcher/package.nix
 create mode 100755 pkgs/by-name/im/imapwatcher/setup.py

diff --git a/pkgs/by-name/im/imapwatcher/beforeMain.py b/pkgs/by-name/im/imapwatcher/beforeMain.py
new file mode 100644
index 000000000000..53f1507e827c
--- /dev/null
+++ b/pkgs/by-name/im/imapwatcher/beforeMain.py
@@ -0,0 +1,8 @@
+from pathlib import Path
+from runpy import run_path
+
+pkg_dir = Path(__file__).resolve().parent
+
+def execute_main():
+    script_pth = pkg_dir / "main.py"
+    run_path(str(script_pth), run_name="__main__")
diff --git a/pkgs/by-name/im/imapwatcher/package.nix b/pkgs/by-name/im/imapwatcher/package.nix
new file mode 100755
index 000000000000..84198f8f1ee7
--- /dev/null
+++ b/pkgs/by-name/im/imapwatcher/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  replaceVars,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "IMAPWatcher";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "OpenIndex";
+    repo = "IMAPWatcher";
+    tag = version;
+    hash = "sha256-x+tQ/B10EMf20e1w2FhNpW/LhSfU0/Ef6uu8KkuQYao=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+  ];
+
+  dependencies = with python3.pkgs; [
+    imapclient
+  ];
+
+  postPatch =
+    let
+      setup = replaceVars ./setup.py {
+        inherit pname version;
+      };
+    in
+    ''
+      ln -s ${setup} setup.py
+      ln -s ${./beforeMain.py} src/beforeMain.py
+    '';
+
+  meta = {
+    description = "Watches one or more IMAP accounts for incoming messages via IMAP IDLE";
+    homepage = "https://github.com/OpenIndex/IMAPWatcher";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ baksa ];
+    mainProgram = "imapwatcher";
+  };
+}
diff --git a/pkgs/by-name/im/imapwatcher/setup.py b/pkgs/by-name/im/imapwatcher/setup.py
new file mode 100755
index 000000000000..3c08b4d330cb
--- /dev/null
+++ b/pkgs/by-name/im/imapwatcher/setup.py
@@ -0,0 +1,12 @@
+from setuptools import setup, find_packages
+
+setup(
+    name='@pname@',
+    version='@version@',
+    install_requires=[
+        "imapclient"
+    ],
+    entry_points={
+        'console_scripts': ['imapwatcher=beforeMain:execute_main']
+    },
+)
