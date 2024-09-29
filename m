From: "Marius Drechsler" <m.drechsler02@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spiel: init at 0.5.1
Date: Sun, 29 Sep 2024 19:56:21 +0000
Message-ID: <345350.patch.4a138241ed49@nixpkgs.nixlore.dev>
In-Reply-To: <345350@nixpkgs.nixlore.dev>
References: <345350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345350/commits/4a138241ed4917a65ab73160dff5f07b1d10e181
X-GitHub-Login: mariunaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spiel/package.nix | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/sp/spiel/package.nix

diff --git a/pkgs/by-name/sp/spiel/package.nix b/pkgs/by-name/sp/spiel/package.nix
new file mode 100644
index 000000000000..bc32b758c41c
--- /dev/null
+++ b/pkgs/by-name/sp/spiel/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+let
+  # Override textual version to 0.11.1 because slide transitions are broken otherwise
+  textualOverride = python3Packages.buildPythonPackage rec {
+    pname = "textual";
+    version = "0.11.1";
+
+    src = fetchPypi {
+      pname = "textual";
+      inherit version;
+      sha256 = "sha256-mwJ4U7aGrJVho9xvK2N6JQifLuZ6nje7850Np1Z2lLA=";
+    };
+  };
+in
+python3Packages.buildPythonApplication rec {
+  pname = "spiel";
+  version = "0.5.1";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-5Xrc2X14RP0ik4IwB9RA1Uhp2OTjHn2/LT+LN3ZCNoc=";
+  };
+
+  dependencies = with python3Packages; [
+    poetry-core
+    more-itertools
+    rich
+    typer
+    watchfiles
+    pillow
+    textualOverride
+  ];
+
+  meta = with lib; {
+    description = "Framework for building and presenting richly-styled presentations in a terminal using Python.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mariunaise ];
+  };
+}
