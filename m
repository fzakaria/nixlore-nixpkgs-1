From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pywhat: init at 5.1.0
Date: Mon, 01 Apr 2024 22:18:52 +0000
Message-ID: <300803.patch.6b0d0d2e11c0@nixpkgs.nixlore.dev>
In-Reply-To: <300803@nixpkgs.nixlore.dev>
References: <300803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300803/commits/6b0d0d2e11c0d6cffb0c3da24976896c79098458
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyWhat/package.nix | 62 ++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/py/pyWhat/package.nix

diff --git a/pkgs/by-name/py/pyWhat/package.nix b/pkgs/by-name/py/pyWhat/package.nix
new file mode 100644
index 000000000000..efca704fbd44
--- /dev/null
+++ b/pkgs/by-name/py/pyWhat/package.nix
@@ -0,0 +1,62 @@
+{
+  lib
+, python3
+, fetchPypi
+}:
+
+let
+  python = python3.override {
+    packageOverrides = self: super: {
+      click = super.click.overridePythonAttrs (oldAttrs: rec {
+        version = "7.1.2";
+        src = fetchPypi {
+          pname = "click";
+          inherit version;
+          hash = "sha256-0rUlXHxjSbwb0eWeCM0SrLvWPOZJ8liHVXg6qU37axo=";
+        };
+          doCheck = false;
+      });
+      rich = super.rich.overridePythonAttrs (oldAttrs: rec {
+        version = "10.16.2";
+        src = fetchPypi {
+          pname = "rich";
+          inherit version;
+          hash = "sha256-cgl0aJlg4Gwu/bVDJ/i/DNvfTq5K1ztslCE8rUBcNxs=";
+        };
+          doCheck = false;
+          dependencies = with python3.pkgs;[
+            colorama
+            commonmark
+          ];
+      });
+    };
+  };
+in
+python.pkgs.buildPythonApplication rec {
+  pname = "pywhat";
+  version = "5.1.0";
+  pyproject = true;
+
+  src = fetchPypi{
+    inherit pname version;
+    hash = "sha256-im8rMGD1zpgIgCuco+r5HhnJMuTqoDpMLlJV0LqthcQ=";
+  };
+
+  build-system = with python.pkgs; [
+    poetry-core
+    setuptools
+  ];
+  dependencies = with python.pkgs; [
+    wheel
+    click
+    rich
+  ];
+
+  meta = with lib;{
+    description = "Identify anything. pyWhat easily lets you identify emails, IP addresses, and more. Feed it a .pcap file or some text and it'll tell you what it is!";
+    homepage = "https://github.com/bee-san/pyWhat";
+    license = licenses.mit;
+    maintainers = with maintainers; [ByteSudoer];
+    mainProgram = "pywhat";
+  };
+}
