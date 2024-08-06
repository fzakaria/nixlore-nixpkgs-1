From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix-banktool: init at 1.0.0
Date: Tue, 06 Aug 2024 20:11:32 +0000
Message-ID: <332813.patch.a30d7bea2c0e@nixpkgs.nixlore.dev>
In-Reply-To: <332813@nixpkgs.nixlore.dev>
References: <332813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332813/commits/a30d7bea2c0ef57f64df6b357347bd4da4af9b01
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Import bank transaction from FinTS into Pretix.
---
 pkgs/by-name/pr/pretix-banktool/package.nix | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/pr/pretix-banktool/package.nix

diff --git a/pkgs/by-name/pr/pretix-banktool/package.nix b/pkgs/by-name/pr/pretix-banktool/package.nix
new file mode 100644
index 000000000000..9628e2dbda72
--- /dev/null
+++ b/pkgs/by-name/pr/pretix-banktool/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  fetchpatch2,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pretix-banktool";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pretix";
+    repo = "pretix-banktool";
+    rev = "v${version}";
+    hash = "sha256-vYHjotx1RujPV53Ei7bXAc3kL/3cwbWQB1T3sQ15MFA=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      # migrate to pyproject.toml, relax constraints
+      url = "https://github.com/pretix/pretix-banktool/commit/48a8125aba86d70f62c2b1f88bcf21c783402589.patch";
+      hash = "sha256-HbVzWoI5LlNyh0MZnPsLmzu7RMY8/BDfOwgDWMD+k5w=";
+    })
+  ];
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    click
+    fints
+    requests
+    mt-940
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [ "pretix_banktool" ];
+
+  meta = with lib; {
+    description = "Automatic bank data upload tool for pretix (with FinTS client)";
+    homepage = "https://github.com/pretix/pretix-banktool";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ hexa ];
+    mainProgram = "pretix-banktool";
+  };
+}
