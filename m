From: "Michael Glass" <me@mike.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mydumper: copy pre-built docs instead of building them
Date: Fri, 21 Feb 2025 11:07:35 +0000
Message-ID: <383894.patch.d8e8273ddca3@nixpkgs.nixlore.dev>
In-Reply-To: <383894@nixpkgs.nixlore.dev>
References: <383894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383894/commits/d8e8273ddca3a26c3077c05c718d5d252c241061
X-GitHub-Login: michaelglass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mydumper/package.nix | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/my/mydumper/package.nix b/pkgs/by-name/my/mydumper/package.nix
index 88fe4124355f..68e8fda87c6f 100644
--- a/pkgs/by-name/my/mydumper/package.nix
+++ b/pkgs/by-name/my/mydumper/package.nix
@@ -3,9 +3,8 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  installShellFiles,
   pkg-config,
-  sphinx,
-  python3Packages,
   glib,
   pcre,
   pcre2,
@@ -45,11 +44,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
-    # for docs
-    sphinx
-    python3Packages.furo
-    python3Packages.sphinx-copybutton
-    python3Packages.sphinx-inline-tabs
+    installShellFiles
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -73,7 +68,6 @@ stdenv.mkDerivation rec {
     ];
 
   cmakeFlags = [
-    "-DBUILD_DOCS=ON"
     "-DCMAKE_SKIP_BUILD_RPATH=ON"
     "-DMYSQL_INCLUDE_DIR=${lib.getDev libmysqlclient}/include/mysql"
   ];
@@ -92,14 +86,13 @@ stdenv.mkDerivation rec {
     # as of mydumper v0.14.5-1, mydumper tries to install its config to /etc
     substituteInPlace CMakeLists.txt\
       --replace-fail "/etc" "$out/etc"
-
-    # as of mydumper v0.16.5-1, mydumper disables building docs by default
-    substituteInPlace CMakeLists.txt\
-        --replace-fail "#  add_subdirectory(docs)" "add_subdirectory(docs)"
   '';
 
-  preBuild = ''
-    cp -r $src/docs/images ./docs
+  # copy man files & docs over
+  postInstall = ''
+    installManPage $src/docs/man/*
+    mkdir -p $doc/share/doc/mydumper
+    cp -r $src/docs/html/* $doc/share/doc/mydumper
   '';
 
   passthru.updateScript = nix-update-script {
