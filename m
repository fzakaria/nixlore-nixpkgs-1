From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jnitrace: init at 3.3.1
Date: Mon, 24 Mar 2025 15:26:41 +0000
Message-ID: <392738.patch.da3e442de894@nixpkgs.nixlore.dev>
In-Reply-To: <392738@nixpkgs.nixlore.dev>
References: <392738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392738/commits/da3e442de894c53ad34fc1f15674d7201196a669
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jn/jnitrace/package.nix | 30 ++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/jn/jnitrace/package.nix

diff --git a/pkgs/by-name/jn/jnitrace/package.nix b/pkgs/by-name/jn/jnitrace/package.nix
new file mode 100644
index 000000000000..52d31747dbf3
--- /dev/null
+++ b/pkgs/by-name/jn/jnitrace/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "jnitrace";
+  version = "3.3.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-b8azmlYbNEFSUN3MjqpUqNlBTKT0JTLpCVBkk9Rx7+0=";
+  };
+
+  dependencies = with python3Packages; [
+    frida-python
+    colorama
+    hexdump
+    setuptools
+  ];
+
+  meta = {
+    description = "Frida based tool that traces usage of the JNI API in Android apps";
+    homepage = "https://github.com/chame1eon/jnitrace";
+    maintainers = [ lib.maintainers.axka ];
+    license = lib.licenses.mit;
+    mainProgram = "jnitrace";
+  };
+}
