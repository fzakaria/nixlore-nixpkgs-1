From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cufflinks: fix Numpy 2 compat
Date: Mon, 06 Jan 2025 09:31:13 +0000
Message-ID: <371377.patch.47d68acbacdb@nixpkgs.nixlore.dev>
In-Reply-To: <371377@nixpkgs.nixlore.dev>
References: <371377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371377/commits/47d68acbacdb0974078abec9e0b67de560c15c97
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/cufflinks/default.nix |  6 ++++++
 .../python-modules/cufflinks/numpy2.patch            | 12 ++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/python-modules/cufflinks/numpy2.patch

diff --git a/pkgs/development/python-modules/cufflinks/default.nix b/pkgs/development/python-modules/cufflinks/default.nix
index 6f550580a208..f662f49ae6c4 100644
--- a/pkgs/development/python-modules/cufflinks/default.nix
+++ b/pkgs/development/python-modules/cufflinks/default.nix
@@ -23,6 +23,12 @@ buildPythonPackage rec {
     hash = "sha256-SMGzQG3AMABBIZZkie68VRjOpw/U4/FjebSRMoUBpkQ=";
   };
 
+  patches = [
+    # fix for Numpy 2.x
+    # https://github.com/santosjorge/cufflinks/pull/288
+    ./numpy2.patch
+  ];
+
   # replace duplicated pandas method
   # https://github.com/santosjorge/cufflinks/pull/249#issuecomment-1759619149
   postPatch = ''
diff --git a/pkgs/development/python-modules/cufflinks/numpy2.patch b/pkgs/development/python-modules/cufflinks/numpy2.patch
new file mode 100644
index 000000000000..c87308d09998
--- /dev/null
+++ b/pkgs/development/python-modules/cufflinks/numpy2.patch
@@ -0,0 +1,12 @@
+diff --git a/cufflinks/colors.py b/cufflinks/colors.py
+index 55c75fb..d0b5b78 100644
+--- a/cufflinks/colors.py
++++ b/cufflinks/colors.py
+@@ -37,6 +37,7 @@ def to_rgba(color, alpha):
+             to_rgba('#f03',0.7)
+             to_rgba('rgb(23,23,23)',.5)
+     """
++    alpha = float(alpha)
+     if type(color) == tuple:
+         color, alpha = color
+     color = color.lower()
