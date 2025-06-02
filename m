From: "noiioiu" <noiioiu@cocaine.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tkinter-gl: init at 1.0
Date: Mon, 02 Jun 2025 16:23:16 +0000
Message-ID: <413285.patch.23fc3c4e5ad3@nixpkgs.nixlore.dev>
In-Reply-To: <413285@nixpkgs.nixlore.dev>
References: <413285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413285/commits/23fc3c4e5ad3028481d573fdb32dd35a2b49afc3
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
index 000000000000..5e4902f2fe44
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
+buildPythonPackage rec {
+  pname = "tkinter-gl";
+  version = "1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "3-manifolds";
+    repo = "tkinter_gl";
+    tag = "v${version}_as_released";
+    hash = "sha256-ObI8EEQ7mAOAuV6f+Ld4HH0xkFzqiAZqHDvzjwPA/wM";
+  };
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [ tkinter ];
+
+  pythonImportsCheck = [ "tkinter_gl" ];
+
+  meta = {
+    description = "Base class for GL rendering surfaces in tkinter";
+    changelog = "https://github.com/3-manifolds/tkinter_gl/releases/tag/${src.tag}";
+    homepage = "https://github.com/3-manifolds/tkinter_gl";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ noiioiu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3aad48eeb4c9..02dab304fac6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17537,6 +17537,8 @@ self: super: with self; {
     py = python.override (lib.optionalAttrs (!python.isPyPy) { x11Support = true; });
   };
 
+  tkinter-gl = callPackage ../development/python-modules/tkinter-gl { };
+
   tld = callPackage ../development/python-modules/tld { };
 
   tldextract = callPackage ../development/python-modules/tldextract { };
