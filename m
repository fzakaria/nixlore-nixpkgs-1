From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] macs3: init at 3.0.1
Date: Sun, 25 Aug 2024 16:05:22 +0000
Message-ID: <337281.patch.81e45cb7a435@nixpkgs.nixlore.dev>
In-Reply-To: <337281@nixpkgs.nixlore.dev>
References: <337281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337281/commits/81e45cb7a435549297ace555ff2a6f4a38018de9
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macs3/package.nix | 61 +++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ma/macs3/package.nix

diff --git a/pkgs/by-name/ma/macs3/package.nix b/pkgs/by-name/ma/macs3/package.nix
new file mode 100644
index 000000000000..e4ab5d0cba0c
--- /dev/null
+++ b/pkgs/by-name/ma/macs3/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  simde,
+  zlib,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "macs3";
+  version = "3.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "macs3-project";
+    repo = "MACS";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-kiBZ3Y4JD+BzVlvmgxtGQNEUcduqri9fG85f2Al1hwY=";
+  };
+
+  postPatch = ''
+    ln -s ${simde.src}/simde/* MACS3/fermi-lite/lib
+  '';
+
+  buildInputs = [ zlib ];
+
+  build-system = with python3Packages; [
+    cykhash
+    cython
+    hmmlearn
+    numpy
+    scikit-learn
+    scipy
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    cykhash
+    hmmlearn
+    numpy
+    scikit-learn
+    scipy
+  ];
+
+  pythonImportsCheck = [ "MACS3" ];
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  preCheck = ''
+    rm -r MACS3
+  '';
+
+  meta = {
+    description = "Model-based Analysis of ChIP-Seq";
+    homepage = "https://github.com/macs3-project/MACS";
+    changelog = "https://github.com/macs3-project/MACS/blob/${src.rev}/ChangeLog";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ natsukium ];
+    mainProgram = "macs3";
+  };
+}
