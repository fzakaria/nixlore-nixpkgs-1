From: "Per Stark" <perstark.se@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epy: init at 2023.6.11
Date: Mon, 26 Feb 2024 07:45:06 +0000
Message-ID: <291516.patch.52e7c4d8d0d6@nixpkgs.nixlore.dev>
In-Reply-To: <291516@nixpkgs.nixlore.dev>
References: <291516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291516/commits/52e7c4d8d0d64cabcb411e8942fbb112cef19dac
X-GitHub-Login: perstarkse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epy/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ep/epy/package.nix

diff --git a/pkgs/by-name/ep/epy/package.nix b/pkgs/by-name/ep/epy/package.nix
new file mode 100644
index 000000000000..5bf3455bc48a
--- /dev/null
+++ b/pkgs/by-name/ep/epy/package.nix
@@ -0,0 +1,28 @@
+{ lib, python3Packages, fetchPypi }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "epy";
+  version = "2023.6.11";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "epy_reader";
+    hash = "sha256-gel503e8DXjrMJK9lpAZ6GxQsrahKX+SjiyRwKbiJUY=";
+  };
+
+  nativeBuildInputs = [ python3Packages.poetry-core ];
+
+  pythonImportsCheck = [
+    "epy_reader.cli"
+    "epy_reader.reader"
+  ];
+
+  meta = {
+    description = "CLI Ebook Reader";
+    homepage = "https://github.com/wustho/epy";
+    mainProgram = "epy";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ perstark ];
+  };
+}
