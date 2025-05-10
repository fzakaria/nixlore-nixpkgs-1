From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickserve: drop
Date: Sat, 10 May 2025 16:32:12 +0000
Message-ID: <405937.patch.02c22c235870@nixpkgs.nixlore.dev>
In-Reply-To: <405937@nixpkgs.nixlore.dev>
References: <405937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405937/commits/02c22c235870529fe566a9ad6056862ae3dde558
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is dead since somewhere in 2021. There are many alternatives for 'simple HTTP server'
---
 pkgs/by-name/qu/quickserve/package.nix | 44 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/qu/quickserve/package.nix

diff --git a/pkgs/by-name/qu/quickserve/package.nix b/pkgs/by-name/qu/quickserve/package.nix
deleted file mode 100644
index 8c4535b16c84..000000000000
--- a/pkgs/by-name/qu/quickserve/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  makeWrapper,
-  fetchzip,
-  python3,
-  python3Packages,
-}:
-let
-  threaded_servers = python3Packages.buildPythonPackage {
-    name = "threaded_servers";
-    src = fetchzip {
-      url = "https://xyne.archlinux.ca/projects/python3-threaded_servers/src/python3-threaded_servers-2018.6.tar.xz";
-      sha256 = "1irliz90a1dk4lyl7mrfq8qnnrfad9czvbcw1spc13zyai66iyhf";
-    };
-
-    # stuff we don't care about pacserve
-    doCheck = false;
-  };
-  wrappedPython = python3.withPackages (_: [ threaded_servers ]);
-in
-stdenv.mkDerivation {
-  pname = "quickserve";
-  version = "2018";
-
-  dontUnpack = true;
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    makeWrapper ${wrappedPython}/bin/python $out/bin/quickserve \
-      --add-flags -mThreadedServers.PeeredQuickserve
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Simple HTTP server for quickly sharing files";
-    homepage = "https://xyne.archlinux.ca/projects/quickserve/";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ lassulus ];
-    mainProgram = "quickserve";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 08350e4c731c..39d4ad33e042 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1581,6 +1581,7 @@ mapAliases {
   quicklispPackagesFor = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   quicklispPackagesGCL = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   quicklispPackagesSBCL = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
+  quickserve = throw "'quickserve' has been removed because its upstream is unavailable"; # Added 2025-05-10
   qxw = throw "'qxw' has been removed due to lack of maintenance upstream. Consider using 'crosswords' instead"; # Added 2024-10-19
 
   ### R ###
