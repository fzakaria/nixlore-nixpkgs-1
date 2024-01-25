From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add top-level serles-acme package
Date: Thu, 25 Jan 2024 10:50:45 +0000
Message-ID: <283736.patch.066dada36870@nixpkgs.nixlore.dev>
In-Reply-To: <283736@nixpkgs.nixlore.dev>
References: <283736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283736/commits/066dada36870ed65b6cab3764f2c33a518f98c88
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/serles-acme/default.nix        | 44 +++++++++++++++++++
 .../python-modules/serles-acme/default.nix    | 24 +++++-----
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 59 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/applications/networking/serles-acme/default.nix

diff --git a/pkgs/applications/networking/serles-acme/default.nix b/pkgs/applications/networking/serles-acme/default.nix
new file mode 100644
index 000000000000..652bd60875f8
--- /dev/null
+++ b/pkgs/applications/networking/serles-acme/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, python3 }:
+
+let
+  python = python3;
+  serles-acme = python.pkgs.serles-acme;
+in
+stdenv.mkDerivation rec {
+  inherit (serles-acme) pname version;
+  inherit python;
+
+  nativeBuildInputs = [ python.pkgs.wrapPython ];
+  dontUnpack = true;
+
+  pythonPath = [
+    serles-acme
+    python.pkgs.gunicorn
+  ];
+
+  gunicornScript = ''
+    #!/bin/sh
+    exec python -m gunicorn.app.wsgiapp "serles:create_app()" "$@"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    wrapPythonPrograms
+
+    mkdir -p $out/bin
+
+    echo "$gunicornScript" > $out/bin/serles
+    chmod +x $out/bin/serles
+    wrapProgram $out/bin/serles \
+      --set PATH ${python.pkgs.python}/bin \
+      --set PYTHONPATH $program_PYTHONPATH
+
+    runHook postInstall
+  '';
+
+  meta = {
+    inherit (serles-acme.meta) homepage description platforms maintainers license;
+    mainProgram = "serles";
+  };
+}
diff --git a/pkgs/development/python-modules/serles-acme/default.nix b/pkgs/development/python-modules/serles-acme/default.nix
index d0068ec718cd..62cf4e18f2e0 100644
--- a/pkgs/development/python-modules/serles-acme/default.nix
+++ b/pkgs/development/python-modules/serles-acme/default.nix
@@ -1,15 +1,16 @@
 { lib
-  , buildPythonPackage
-  , fetchFromGitHub
-  , flask
-  , flask-restful
-  , flask-sqlalchemy
-  , requests
-  , jwcrypto
-  , cryptography
-  , dnspython
-  , gunicorn
-  , pip
+, buildPythonPackage
+, fetchFromGitHub
+, flask
+, flask-restful
+, flask-sqlalchemy
+, requests
+, jwcrypto
+, cryptography
+, dnspython
+, gunicorn
+, pip
+, zeep
 }:
 
 buildPythonPackage rec {
@@ -32,6 +33,7 @@ buildPythonPackage rec {
     jwcrypto
     cryptography
     dnspython
+    zeep
   ];
 
   patches = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d895297e963..9748f07a024d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17229,6 +17229,8 @@ with pkgs;
 
   serialdv = callPackage ../development/libraries/serialdv {  };
 
+  serles-acme = callPackage ../applications/networking/serles-acme { };
+
   serpent = callPackage ../development/compilers/serpent { };
 
   shmig = callPackage ../development/tools/database/shmig { };
