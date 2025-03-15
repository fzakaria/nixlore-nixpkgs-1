From: "Ralph Seichter" <github@seichter.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stown: init at 1.2.0
Date: Sat, 15 Mar 2025 00:00:39 +0000
Message-ID: <389975.patch.118643975975@nixpkgs.nixlore.dev>
In-Reply-To: <389975@nixpkgs.nixlore.dev>
References: <389975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389975/commits/1186439759756dd659e3d0e4a3bc342a0ec3169c
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manage file system object mapping via symlinks. Lightweight
alternative to GNU Stow.

Signed-off-by: Ralph Seichter <github@seichter.de>
---
 pkgs/by-name/st/stown/package.nix | 41 +++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/st/stown/package.nix

diff --git a/pkgs/by-name/st/stown/package.nix b/pkgs/by-name/st/stown/package.nix
new file mode 100644
index 000000000000..7a85908e97b0
--- /dev/null
+++ b/pkgs/by-name/st/stown/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  tree,
+  versionCheckHook,
+}:
+let
+  version = "1.2.0";
+in
+python3Packages.buildPythonApplication {
+  pname = "stown";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rseichter";
+    repo = "stown";
+    tag = version;
+    hash = "sha256-iHeqmlo7be28ISJfPZ7GZC2gj2VVgt20ORnfYVToo0A=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    tree
+    versionCheckHook
+  ];
+
+  meta = {
+    description = "Manage file system object mapping via symlinks. Lightweight alternative to GNU Stow";
+    homepage = "https://www.seichter.de/stown/";
+    changelog = "https://github.com/rseichter/stown/blob/${version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ rseichter ];
+    mainProgram = "stown";
+  };
+}
