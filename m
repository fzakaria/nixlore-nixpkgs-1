From: "0xthefr34k" <tayayassine6@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] powerview: init at 2025.0.4
Date: Sat, 15 Mar 2025 01:16:34 +0000
Message-ID: <389987.patch.52bb83f3bdc9@nixpkgs.nixlore.dev>
In-Reply-To: <389987@nixpkgs.nixlore.dev>
References: <389987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389987/commits/52bb83f3bdc91af64f087d37d0e5c93c2d443d6a
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powerview/package.nix | 53 +++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/po/powerview/package.nix

diff --git a/pkgs/by-name/po/powerview/package.nix b/pkgs/by-name/po/powerview/package.nix
new file mode 100644
index 000000000000..3ce5c46d8ab9
--- /dev/null
+++ b/pkgs/by-name/po/powerview/package.nix
@@ -0,0 +1,53 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "powerview";
+  version = "2025.0.4";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "aniqfakhrul";
+    repo = "powerview.py";
+    rev = "main";
+    hash = "sha256-855smi1qmEgeso30fXj2ivnvVYtAUrs3ps0EclDbZz0=";
+  };
+
+  build-system = with python3Packages; [
+    poetry-core
+  ];
+
+  dependencies = with python3Packages; [
+    impacket
+    ldap3-bleeding-edge
+    dnspython
+    future
+    gnureadline
+    validators
+    dsinternals
+    chardet
+    tabulate
+    requests-ntlm
+    python-dateutil
+    flask
+  ];
+
+  # Exclude argparse from runtime dependency checks since it is part of Python's standard library
+  pythonRemoveDeps = [ "argparse" ];
+
+  doCheck = false;
+
+  meta = {
+    description = "PowerView.py is an alternative for the awesome original PowerView.ps1 script.";
+    longDescription = ''
+      PowerView.py is an alternative for the awesome original PowerView.ps1 script.
+      Most of the modules used in PowerView are available here (some of the flags are changed).
+      The main goal is to achieve an interactive session without having to repeatedly authenticate to LDAP.
+    '';
+    homepage = "https://github.com/aniqfakhrul/powerview.py";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "powerview";
+  };
+}
