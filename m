From: "Michael Livshin" <mlivshin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] rassumfrassum: init at 0.3.3
Date: Fri, 08 Nov 2024 22:40:34 +0000
Message-ID: <354622.patch.e84c95f6240d@nixpkgs.nixlore.dev>
In-Reply-To: <354622@nixpkgs.nixlore.dev>
References: <354622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354622/commits/e84c95f6240d1cb13e6d0c7aa373af2aa9ad9a72
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build with checks disabled, at least for the time being.
---
 pkgs/by-name/ra/rassumfrassum/package.nix | 58 +++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ra/rassumfrassum/package.nix

diff --git a/pkgs/by-name/ra/rassumfrassum/package.nix b/pkgs/by-name/ra/rassumfrassum/package.nix
new file mode 100644
index 000000000000..888e4271c98b
--- /dev/null
+++ b/pkgs/by-name/ra/rassumfrassum/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  basedpyright,
+  # codebook,
+  ruff,
+  ty,
+}:
+
+let
+  version = "0.3.3";
+in
+python3Packages.buildPythonApplication {
+  pname = "rassumfrassum";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "joaotavora";
+    repo = "rassumfrassum";
+    tag = "v${version}";
+    hash = "sha256-3Hcews5f7o45GUmFdpLwkAHf0bthC1tUikkxau952Ec=";
+  };
+
+  postPatch = ''
+    patchShebangs rass test/
+  '';
+
+  build-system = [ python3Packages.setuptools ];
+
+  # The test suite is timing-sensitive at present and running it on
+  # Hydra does not add much value in any case, given that this package
+  # depends on nothing but core Python, and that nothing depends on
+  # this package...
+  doCheck = false;
+
+  # ...but let's have the plumbing in place for if/when it becomes
+  # possible to run tests on Hydra reliably.
+  nativeCheckInputs = [
+    # codebook (does not work in sandbox)
+    basedpyright
+    ruff
+    ty
+  ];
+
+  checkPhase = ''
+    test/run-all.sh
+  '';
+
+  meta = {
+    description = "Connect an LSP client to multiple LSP servers";
+    homepage = "https://github.com/joaotavora/rassumfrassum";
+    changelog = "https://github.com/joaotavora/rassumfrassum/releases/tag/v${version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.cmm ];
+  };
+}
