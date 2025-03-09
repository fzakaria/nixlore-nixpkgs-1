From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uv-sort: init at 0.5.0
Date: Sun, 09 Mar 2025 06:37:11 +0000
Message-ID: <388382.patch.699421107e50@nixpkgs.nixlore.dev>
In-Reply-To: <388382@nixpkgs.nixlore.dev>
References: <388382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388382/commits/699421107e50dc956efa03a81339e46642e530c4
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uv-sort/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/uv/uv-sort/package.nix

diff --git a/pkgs/by-name/uv/uv-sort/package.nix b/pkgs/by-name/uv/uv-sort/package.nix
new file mode 100644
index 000000000000..5ef3a21e9d7d
--- /dev/null
+++ b/pkgs/by-name/uv/uv-sort/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "uv-sort";
+  version = "0.5.0";
+  pyproject = true;
+
+  # Build from GitHub does not work. Use fetchPypi instead of fetchFromGitHub.
+  # See https://github.com/NixOS/nixpkgs/pull/388382#issuecomment-2708857805
+  src = fetchPypi {
+    pname = "uv_sort";
+    inherit version;
+    hash = "sha256-qCShDuKBFS4omcsntZ1wzRtAKTbp8CfTw0IIAgxBvcE=";
+  };
+
+  build-system = with python3Packages; [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = with python3Packages; [
+    packaging
+    tomlkit
+    typer
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+  ];
+
+  meta = {
+    description = "Sort uv's dependencies alphabetically";
+    homepage = "https://github.com/ninoseki/uv-sort";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aaronjheng ];
+    mainProgram = "uv-sort";
+  };
+}
