From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Adjust to by-name convention
Date: Thu, 25 Jan 2024 10:50:46 +0000
Message-ID: <283736.patch.d084a97235fe@nixpkgs.nixlore.dev>
In-Reply-To: <283736@nixpkgs.nixlore.dev>
References: <283736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283736/commits/d084a97235fe846e9aaea0010ee1ff3be7494de2
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/serles-acme/default.nix        | 44 -------------------
 pkgs/by-name/se/serles-acme/package.nix       | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 44 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/applications/networking/serles-acme/default.nix
 create mode 100644 pkgs/by-name/se/serles-acme/package.nix

diff --git a/pkgs/applications/networking/serles-acme/default.nix b/pkgs/applications/networking/serles-acme/default.nix
deleted file mode 100644
index 652bd60875f8..000000000000
--- a/pkgs/applications/networking/serles-acme/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ stdenv, python3 }:
-
-let
-  python = python3;
-  serles-acme = python.pkgs.serles-acme;
-in
-stdenv.mkDerivation rec {
-  inherit (serles-acme) pname version;
-  inherit python;
-
-  nativeBuildInputs = [ python.pkgs.wrapPython ];
-  dontUnpack = true;
-
-  pythonPath = [
-    serles-acme
-    python.pkgs.gunicorn
-  ];
-
-  gunicornScript = ''
-    #!/bin/sh
-    exec python -m gunicorn.app.wsgiapp "serles:create_app()" "$@"
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    wrapPythonPrograms
-
-    mkdir -p $out/bin
-
-    echo "$gunicornScript" > $out/bin/serles
-    chmod +x $out/bin/serles
-    wrapProgram $out/bin/serles \
-      --set PATH ${python.pkgs.python}/bin \
-      --set PYTHONPATH $program_PYTHONPATH
-
-    runHook postInstall
-  '';
-
-  meta = {
-    inherit (serles-acme.meta) homepage description platforms maintainers license;
-    mainProgram = "serles";
-  };
-}
diff --git a/pkgs/by-name/se/serles-acme/package.nix b/pkgs/by-name/se/serles-acme/package.nix
new file mode 100644
index 000000000000..652bd60875f8
--- /dev/null
+++ b/pkgs/by-name/se/serles-acme/package.nix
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9748f07a024d..8d895297e963 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17229,8 +17229,6 @@ with pkgs;
 
   serialdv = callPackage ../development/libraries/serialdv {  };
 
-  serles-acme = callPackage ../applications/networking/serles-acme { };
-
   serpent = callPackage ../development/compilers/serpent { };
 
   shmig = callPackage ../development/tools/database/shmig { };
