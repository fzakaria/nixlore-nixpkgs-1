From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dmenu-extended: init at 1.2.1
Date: Wed, 03 Apr 2024 01:37:29 +0000
Message-ID: <301107.patch.c724fb09d762@nixpkgs.nixlore.dev>
In-Reply-To: <301107@nixpkgs.nixlore.dev>
References: <301107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301107/commits/c724fb09d762a2be3b1e6a55073043cd29359785
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmenu-extended/package.nix | 39 ++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/dm/dmenu-extended/package.nix

diff --git a/pkgs/by-name/dm/dmenu-extended/package.nix b/pkgs/by-name/dm/dmenu-extended/package.nix
new file mode 100644
index 000000000000..842551ec6f1b
--- /dev/null
+++ b/pkgs/by-name/dm/dmenu-extended/package.nix
@@ -0,0 +1,39 @@
+{
+  lib
+, fetchPypi
+, python3Packages
+, dmenu
+}:
+
+python3Packages.buildPythonApplication rec{
+
+  pname = "dmenu-extended";
+  version = "1.2.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "dmenu_extended";
+    inherit version;
+    hash = "sha256-gO+HYs9I+naD4ZBLTnATWym4b7K0yWbFo4zOvvgYpjM=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    python3Packages.setuptools
+    dmenu
+  ];
+
+  meta = with lib; {
+    description = "An extension to dmenu for quickly opening files and folders";
+    homepage = "https://github.com/MarkHedleyJones/dmenu-extended";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ ByteSudoer ];
+    mainProgram = "dmenu-extended";
+    platforms = platforms.unix;
+  };
+
+}
