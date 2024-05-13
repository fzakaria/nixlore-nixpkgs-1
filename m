From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.hclust2: init at 1.0.0
Date: Mon, 13 May 2024 20:33:48 +0000
Message-ID: <311463.patch.304dd50595f6@nixpkgs.nixlore.dev>
In-Reply-To: <311463@nixpkgs.nixlore.dev>
References: <311463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311463/commits/304dd50595f62f7c4813252fc4724dc2a3092a03
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 .../python-modules/hclust2/default.nix        | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/hclust2/default.nix

diff --git a/pkgs/development/python-modules/hclust2/default.nix b/pkgs/development/python-modules/hclust2/default.nix
new file mode 100644
index 000000000000..dbbf524f0127
--- /dev/null
+++ b/pkgs/development/python-modules/hclust2/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  matplotlib,
+  nix-update-script,
+  numpy,
+  pandas,
+  scipy,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "hclust2";
+  version = "1.0.0";
+
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  src = fetchFromGitHub {
+    owner = "SegataLab";
+    repo = "hclust2";
+    rev = "refs/tags/${version}";
+    hash = "sha256-xdS36Sfxg4bz5ztRbCdD3uq4Dx50E8n501ScMArjwso=";
+  };
+
+  dependencies = [
+    numpy
+    scipy
+    pandas
+    matplotlib
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/SegataLab/hclust2/releases";
+    description = "Tool for plotting heat-maps with several useful options to produce high quality figures that can be used in publication";
+    downloadPage = "https://pypi.org/project/hclust2/#files";
+    homepage = "https://github.com/SegataLab/hclust2";
+    license = lib.licenses.mit;
+    mainProgram = "hclust2.py";
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1390548108c6..5f9363c7a40e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5557,6 +5557,8 @@ self: super: with self; {
 
   hcloud = callPackage ../development/python-modules/hcloud { };
 
+  hclust2 = callPackage ../development/python-modules/hclust2 { };
+
   hcs-utils = callPackage ../development/python-modules/hcs-utils { };
 
   hdbscan = callPackage ../development/python-modules/hdbscan { };
