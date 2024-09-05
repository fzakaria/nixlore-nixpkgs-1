From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.kaleido: Add passthru.tests
Date: Thu, 05 Sep 2024 16:24:26 +0000
Message-ID: <339839.patch.8a56d27d2a30@nixpkgs.nixlore.dev>
In-Reply-To: <339839@nixpkgs.nixlore.dev>
References: <339839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339839/commits/8a56d27d2a303b762418dafe5d651f62e32ebd8d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 46c1ce890a749f6c17b07ce87237e7ebccf5af42)
---
 .../python-modules/kaleido/default.nix            |  3 +++
 pkgs/development/python-modules/kaleido/tests.nix | 15 +++++++++++++++
 pkgs/development/python-modules/kaleido/tests.py  | 11 +++++++++++
 3 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/kaleido/tests.nix
 create mode 100644 pkgs/development/python-modules/kaleido/tests.py

diff --git a/pkgs/development/python-modules/kaleido/default.nix b/pkgs/development/python-modules/kaleido/default.nix
index 726ab291845c..a0229b95be15 100644
--- a/pkgs/development/python-modules/kaleido/default.nix
+++ b/pkgs/development/python-modules/kaleido/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   python,
   buildPythonPackage,
+  callPackage,
   fetchurl,
   autoPatchelfHook,
   bash,
@@ -96,6 +97,8 @@ buildPythonPackage rec {
     #ln -s ${lato}/share/fonts/lato/* $out/${python.sitePackages}/kaleido/executable/xdg/fonts/truetype/lato/
   '';
 
+  passthru.tests.kaleido = callPackage ./tests.nix { };
+
   meta = {
     description = "Fast static image export for web-based visualization libraries with zero dependencies";
     homepage = "https://github.com/plotly/Kaleido";
diff --git a/pkgs/development/python-modules/kaleido/tests.nix b/pkgs/development/python-modules/kaleido/tests.nix
new file mode 100644
index 000000000000..e09f4947a563
--- /dev/null
+++ b/pkgs/development/python-modules/kaleido/tests.nix
@@ -0,0 +1,15 @@
+{
+  runCommand,
+  python,
+  plotly,
+  pandas,
+  kaleido,
+}:
+
+runCommand "${kaleido.pname}-tests" {
+  nativeBuildInputs = [
+    python
+    plotly
+    pandas
+  ];
+} "python3 ${./tests.py}"
diff --git a/pkgs/development/python-modules/kaleido/tests.py b/pkgs/development/python-modules/kaleido/tests.py
new file mode 100644
index 000000000000..0cbcaaae60be
--- /dev/null
+++ b/pkgs/development/python-modules/kaleido/tests.py
@@ -0,0 +1,11 @@
+import plotly.express as px
+import os
+import os.path
+
+out = os.environ["out"]
+if not os.path.exists(out):
+  os.makedirs(out)
+
+outfile = os.path.join(out, "figure.png")
+fig = px.scatter(px.data.iris(), x="sepal_length", y="sepal_width", color="species")
+fig.write_image(outfile, engine="kaleido")
