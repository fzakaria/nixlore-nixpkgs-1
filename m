From: "noiioiu" <noiioiu@cocaine.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python3Packages.tkinter-gl: init at 1.0
Date: Fri, 23 May 2025 00:13:18 +0000
Message-ID: <409968.patch.1e97453ed0ab@nixpkgs.nixlore.dev>
In-Reply-To: <409968@nixpkgs.nixlore.dev>
References: <409968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409968/commits/1e97453ed0abb2c9172167c912dc7b0e2dd42a3e
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tkinter-gl/default.nix     | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/tkinter-gl/default.nix

diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
new file mode 100644
index 000000000000..c8028571dfda
--- /dev/null
+++ b/pkgs/development/python-modules/tkinter-gl/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+  tkinter,
+}:
+
+buildPythonPackage {
+  pname = "tkinter-gl";
+  version = "1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "3-manifolds";
+    repo = "tkinter_gl";
+    # release of version 1.0
+    rev = "6a8cd3af321738ed11bc067965a8e519bfc9dd41";
+    hash = "sha256-ObI8EEQ7mAOAuV6f+Ld4HH0xkFzqiAZqHDvzjwPA/wM=";
+  };
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [ tkinter ];
+
+  pythonImportsCheck = [ "tkinter_gl" ];
+
+  meta = with lib; {
+    description = "A base class for GL rendering surfaces in tkinter.";
+    homepage = "https://github.com/3-manifolds/tkinter_gl";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ noiioiu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3a86631ce72b..754b8f2b223d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17484,6 +17484,8 @@ self: super: with self; {
     py = python.override (lib.optionalAttrs (!python.isPyPy) { x11Support = true; });
   };
 
+  tkinter-gl = callPackage ../development/python-modules/tkinter-gl { };
+
   tld = callPackage ../development/python-modules/tld { };
 
   tldextract = callPackage ../development/python-modules/tldextract { };
