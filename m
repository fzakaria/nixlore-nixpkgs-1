From: "jjtt" <3908945+jjtt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cfv: init at 3.1.0
Date: Sun, 17 Nov 2024 18:14:34 +0000
Message-ID: <356778.patch.59a791c19708@nixpkgs.nixlore.dev>
In-Reply-To: <356778@nixpkgs.nixlore.dev>
References: <356778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356778/commits/59a791c1970848c3d0827eb295fdb3bf49e043fb
X-GitHub-Login: jjtt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfv/package.nix | 43 +++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/cf/cfv/package.nix

diff --git a/pkgs/by-name/cf/cfv/package.nix b/pkgs/by-name/cf/cfv/package.nix
new file mode 100644
index 000000000000..dcac59f78f1d
--- /dev/null
+++ b/pkgs/by-name/cf/cfv/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  pkgs,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "cfv";
+  version = "3.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cfv-project";
+    repo = "cfv";
+    tag = "v${version}";
+    sha256 = "1wxf30gsijsdvhv5scgkq0bqi8qi4dgs9dwppdrca5wxgy7a8sn5";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    cd test
+    python3 test.py
+    runHook postCheck
+  '';
+
+  nativeCheckInputs = [
+    pkgs.cksfv
+  ];
+
+  meta = {
+    description = "Utility to verify and create a wide range of checksums";
+    homepage = "https://github.com/cfv-project/cfv";
+    changelog = "https://github.com/cfv-project/cfv/releases/tag/v${version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ jjtt ];
+    mainProgram = "cfv";
+  };
+}
