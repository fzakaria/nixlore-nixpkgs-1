From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] afusion: init at 1.1.2
Date: Thu, 21 Nov 2024 13:34:49 +0000
Message-ID: <357905.patch.1517e938cd58@nixpkgs.nixlore.dev>
In-Reply-To: <357905@nixpkgs.nixlore.dev>
References: <357905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357905/commits/1517e938cd58dfe173361ecf8b95c1ab4515a94d
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/afusion/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/af/afusion/package.nix

diff --git a/pkgs/by-name/af/afusion/package.nix b/pkgs/by-name/af/afusion/package.nix
new file mode 100644
index 000000000000..edaeb2147928
--- /dev/null
+++ b/pkgs/by-name/af/afusion/package.nix
@@ -0,0 +1,28 @@
+{
+  python3Packages,
+  lib,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "afusion";
+  version = "1.1.2";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "Hanziwww";
+    repo = "AlphaFold3-GUI";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-SoZ9bJ/g3sLaPsXE3Yrq4E9qzj0TQ4o+wAh2OnmYSCw=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    streamlit
+    pandas
+    loguru
+  ];
+}
