From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyuga: init at 1.0.0
Date: Sun, 22 Dec 2024 20:40:19 +0000
Message-ID: <367448.patch.83f3850eec61@nixpkgs.nixlore.dev>
In-Reply-To: <367448@nixpkgs.nixlore.dev>
References: <367448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367448/commits/83f3850eec618542ca41f9b6380b680a5bb7d05e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyuga/package.nix | 47 +++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyuga/package.nix

diff --git a/pkgs/by-name/hy/hyuga/package.nix b/pkgs/by-name/hy/hyuga/package.nix
new file mode 100644
index 000000000000..5c09d2e049de
--- /dev/null
+++ b/pkgs/by-name/hy/hyuga/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "hyuga";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sakuraiyuta";
+    repo = "hyuga";
+    tag = version;
+    hash = "sha256-7TLWx+t9VE1LcjH3z0XGHSeR1kcYy2EjPmvI1fUoilM=";
+  };
+
+  postPatch = ''
+    substituteInPlace hyuga/uri/helper.hy \
+       --replace-fail "{root-path}/.venv/lib" "$out/lib"
+  '';
+
+  build-system = [ python3Packages.poetry-core ];
+
+  dependencies = with python3Packages; [
+    hy
+    hyrule
+    toolz
+    pygls
+    setuptools # required for pkg_resources
+  ];
+
+  pythonRelaxDeps = [ "setuptools" ];
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Yet Another Hy Language Server";
+    mainProgram = "hyuga";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/sakuraiyuta/hyuga";
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
