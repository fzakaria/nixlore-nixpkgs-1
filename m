From: "Merlin Humml" <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] entangled: init at 2.1.12
Date: Wed, 20 Nov 2024 12:55:37 +0000
Message-ID: <357554.patch.d13074d50021@nixpkgs.nixlore.dev>
In-Reply-To: <357554@nixpkgs.nixlore.dev>
References: <357554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357554/commits/d13074d5002195dd5ecc7d98fdf1c1949ea1abde
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #273410
---
 pkgs/by-name/en/entangled/package.nix | 60 +++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/en/entangled/package.nix

diff --git a/pkgs/by-name/en/entangled/package.nix b/pkgs/by-name/en/entangled/package.nix
new file mode 100644
index 000000000000..f20cc1c5cece
--- /dev/null
+++ b/pkgs/by-name/en/entangled/package.nix
@@ -0,0 +1,60 @@
+{
+  python3Packages,
+  lib,
+  brei,
+  copier,
+  fetchFromGitHub,
+  git,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "entangled";
+  version = "2.1.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "entangled";
+    repo = "entangled.py";
+    tag = "v${version}";
+    hash = "sha256-1D/i2vv+VCay8Oz5R86q+7VrA9xt6lYeY0IJPwOyZrQ=";
+  };
+
+  build-system = with python3Packages; [
+    uv-build
+    hatchling
+  ];
+
+  pythonRelaxDeps = [
+    "argh"
+    "tomlkit"
+    "watchdog"
+  ];
+
+  dependencies = with python3Packages; [
+    rich
+    rich-argparse
+    argh
+    brei
+    filelock
+    mawk
+    pyyaml
+    watchdog
+    pexpect
+    tomlkit
+    copier
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    git
+  ];
+
+  meta = src.meta // {
+    description = "Literate programming tool using markdown";
+    homepage = "https://entangled.github.io";
+    maintainers = with lib.maintainers; [ mgttlinger ];
+    platforms = python3Packages.python.meta.platforms;
+    license = lib.licenses.asl20;
+    mainProgram = "entangled";
+  };
+}
