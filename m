From: "Simon Hollingshead" <me@simonhollingshead.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ddddocr: init at 1.5.6
Date: Mon, 19 May 2025 14:59:41 +0000
Message-ID: <408746.patch.323d7dd5fe85@nixpkgs.nixlore.dev>
In-Reply-To: <408746@nixpkgs.nixlore.dev>
References: <408746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408746/commits/323d7dd5fe85cd6089dfc82b3d866a9cd8a6e327
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 +++
 .../python-modules/ddddocr/default.nix        | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/ddddocr/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9792a76c2feb..c83d63214957 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22826,6 +22826,11 @@
     githubId = 10352679;
     name = "Simon Hammes";
   };
+  simonhollingshead = {
+    github = "simonhollingshead";
+    githubId = 3343403;
+    name = "Simon Hollingshead";
+  };
   simonkampe = {
     email = "simon.kampe+nix@gmail.com";
     github = "simonkampe";
diff --git a/pkgs/development/python-modules/ddddocr/default.nix b/pkgs/development/python-modules/ddddocr/default.nix
new file mode 100644
index 000000000000..6df80bb87e25
--- /dev/null
+++ b/pkgs/development/python-modules/ddddocr/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  numpy,
+  onnxruntime,
+  pillow,
+  opencv-python-headless,
+}:
+
+buildPythonPackage rec {
+  pname = "ddddocr";
+  version = "1.5.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-KDmpQL+r4C4yhO8/nSoDcpKqn2QfNVtDqbcL7Onhtz0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+    onnxruntime
+    pillow
+    opencv-python-headless
+  ];
+
+  meta = {
+    description = "OCR library trained against simple CAPTCHAs for Latin and Chinese characters";
+    homepage = "https://github.com/sml2h3/ddddocr";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ simonhollingshead ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16b2f3110776..cefeaecb8a60 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3307,6 +3307,8 @@ self: super: with self; {
 
   dctorch = callPackage ../development/python-modules/dctorch { };
 
+  ddddocr = callPackage ../development/python-modules/ddddocr { };
+
   ddt = callPackage ../development/python-modules/ddt { };
 
   deal = callPackage ../development/python-modules/deal { };
