From: "WeetHet" <stas.ale66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.kmapper: disable tests failing with plotly 6
Date: Thu, 10 Apr 2025 19:31:42 +0000
Message-ID: <397787.patch.7b46b8cddd2f@nixpkgs.nixlore.dev>
In-Reply-To: <397787@nixpkgs.nixlore.dev>
References: <397787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397787/commits/7b46b8cddd2f0c2ee33cce482c1b4678fb33d985
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kmapper/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/kmapper/default.nix b/pkgs/development/python-modules/kmapper/default.nix
index d0a1d730bbce..6475039fb271 100644
--- a/pkgs/development/python-modules/kmapper/default.nix
+++ b/pkgs/development/python-modules/kmapper/default.nix
@@ -47,6 +47,12 @@ buildPythonPackage rec {
     ipywidgets
   ];
 
+  disabledTests = [
+    # broken with plotly 6.0.1, anywidget needed, adding it to nativeCheckInputs doesn't help
+    "test_hovering_widgets_node_hist_fig"
+    "test_format_meta"
+  ];
+
   meta = with lib; {
     description = "Python implementation of Mapper algorithm for Topological Data Analysis";
     homepage = "https://kepler-mapper.scikit-tda.org/";
