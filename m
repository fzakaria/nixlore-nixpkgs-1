From: "Vladimir Panteleev" <git@cy.md>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libbytesize: fix Python bindings
Date: Mon, 25 Dec 2023 08:22:35 +0000
Message-ID: <276662.patch.387bdb9c5e5b@nixpkgs.nixlore.dev>
In-Reply-To: <276662@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662/commits/387bdb9c5e5b712fa37525039e752fcdbf0d705b
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbytesize/package.nix | 12 ++++++++++--
 pkgs/top-level/python-packages.nix      |  2 ++
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libbytesize/package.nix b/pkgs/by-name/li/libbytesize/package.nix
index bd395682cc14..5928f4c9a7ed 100644
--- a/pkgs/by-name/li/libbytesize/package.nix
+++ b/pkgs/by-name/li/libbytesize/package.nix
@@ -11,7 +11,7 @@
   mpfr,
   pcre2,
   pkg-config,
-  python3,
+  python3Packages,
   stdenv,
 }:
 
@@ -41,7 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
     gtk-doc
     libxslt
     pkg-config
-    python3
+    python3Packages.python
+    python3Packages.pythonImportsCheckHook
   ];
 
   buildInputs = [
@@ -52,6 +53,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  postInstall = ''
+    substituteInPlace $out/${python3Packages.python.sitePackages}/bytesize/bytesize.py \
+      --replace-fail 'CDLL("libbytesize.so.1")' "CDLL('$out/lib/libbytesize.so.1')"
+  '';
+
+  pythonImportsCheck = [ "bytesize" ];
+
   meta = {
     homepage = "https://github.com/storaged-project/libbytesize";
     description = "Tiny library providing a C 'class' for working with arbitrary big sizes in bytes";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bb45317ec90d..dadaea76efec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1923,6 +1923,8 @@ self: super: with self; {
 
   bytecode = callPackage ../development/python-modules/bytecode { };
 
+  bytesize = toPythonModule (pkgs.libbytesize.override { python3Packages = self; });
+
   bytewax = callPackage ../development/python-modules/bytewax { };
 
   bz2file = callPackage ../development/python-modules/bz2file { };
