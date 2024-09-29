From: "Marius Drechsler" <m.drechsler02@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spiel: init at 0.5.1
Date: Sun, 29 Sep 2024 18:54:34 +0000
Message-ID: <345343.patch.80fcae6494e8@nixpkgs.nixlore.dev>
In-Reply-To: <345343@nixpkgs.nixlore.dev>
References: <345343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345343/commits/80fcae6494e80268326e737083a2bb1f3aa88821
X-GitHub-Login: mariunaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spiel/package.nix | 38 +++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/sp/spiel/package.nix

diff --git a/pkgs/by-name/sp/spiel/package.nix b/pkgs/by-name/sp/spiel/package.nix
new file mode 100644
index 000000000000..7a59c4e47b16
--- /dev/null
+++ b/pkgs/by-name/sp/spiel/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  python312Packages,
+  callPackage,
+  fetchPypi,
+}:
+
+python312Packages.buildPythonApplication rec {
+  pname = "spiel";
+  version = "0.5.1";
+
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-5Xrc2X14RP0ik4IwB9RA1Uhp2OTjHn2/LT+LN3ZCNoc=";
+  };
+
+  propagatedBuildInputs = with python312Packages; [
+    poetry-core
+    more-itertools
+    rich
+    typer
+    watchfiles
+    pillow
+    textual
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [ "textual" ];
+
+  meta = with lib; {
+    description = "Spiel is a framework for building and presenting richly-styled presentations in your terminal using Python.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mariunaise ];
+  };
+}
