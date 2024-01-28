From: "jfvillablanca" <31008330+jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyflyby: init at 1.9.6
Date: Sun, 28 Jan 2024 07:06:35 +0000
Message-ID: <284453.patch.1b212b8a10a5@nixpkgs.nixlore.dev>
In-Reply-To: <284453@nixpkgs.nixlore.dev>
References: <284453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284453/commits/1b212b8a10a5d2c73c6f8aa64cb4500c3944c981
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyflyby/package.nix | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/py/pyflyby/package.nix

diff --git a/pkgs/by-name/py/pyflyby/package.nix b/pkgs/by-name/py/pyflyby/package.nix
new file mode 100644
index 000000000000..271402c1a46f
--- /dev/null
+++ b/pkgs/by-name/py/pyflyby/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+let
+  version = "1.9.6";
+in
+python3.pkgs.buildPythonApplication rec {
+  inherit version;
+  pname = "pyflyby";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "deshaw";
+    repo = "pyflyby";
+    rev = version;
+    hash = "sha256-QkoFr9tFtZ+ZEWlxe9csrzoYFl9/V2l4hKYfUWsXUdc=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3.pkgs; [
+    six
+    toml
+    isort
+    black
+    ipython
+  ];
+
+  pythonImportsCheck = [ "pyflyby" ];
+
+  meta = {
+    description = "Set of productivity tools for Python";
+    homepage = "https://github.com/deshaw/pyflyby";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jfvillablanca ];
+    mainProgram = "py";
+  };
+}
