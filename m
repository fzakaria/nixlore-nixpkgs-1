From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.kenlm: init at 0.3.0
Date: Fri, 23 May 2025 23:50:30 +0000
Message-ID: <410349.patch.e03ec1d66a9e@nixpkgs.nixlore.dev>
In-Reply-To: <410349@nixpkgs.nixlore.dev>
References: <410349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410349/commits/e03ec1d66a9e4d496f30b648889ce4bcde1c158d
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../python-modules/kenlm/default.nix          | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/kenlm/default.nix

diff --git a/pkgs/development/python-modules/kenlm/default.nix b/pkgs/development/python-modules/kenlm/default.nix
new file mode 100644
index 000000000000..85a75aebd3e6
--- /dev/null
+++ b/pkgs/development/python-modules/kenlm/default.nix
@@ -0,0 +1,41 @@
+{
+  fetchPypi,
+  buildPythonPackage,
+  lib,
+  cmake,
+  boost,
+  eigen,
+  zlib,
+  bzip2,
+  xz,
+}:
+
+buildPythonPackage rec {
+  pname = "kenlm";
+  version = "0.3.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-xGKLuftjyKb5JAA1uLA3OFz8QEy3LpM89Ih4KR7aweg=";
+  };
+
+  preBuild = ''
+    cd ..
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    boost
+    eigen
+    zlib
+    bzip2
+    xz
+  ];
+
+  meta = {
+    description = "Faster and Smaller Language Model Queries";
+    license = lib.licenses.lgpl21;
+    maintainers = [ lib.maintainers.lucasew ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 764bab2093a5..f5cd46aedd04 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7467,6 +7467,8 @@ self: super: with self; {
 
   keke = callPackage ../development/python-modules/keke { };
 
+  kenlm = callPackage ../development/python-modules/kenlm { };
+
   keras = callPackage ../development/python-modules/keras { };
 
   kerberos = callPackage ../development/python-modules/kerberos { };
