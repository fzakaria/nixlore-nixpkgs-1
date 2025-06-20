From: "ArchercatNEO" <tururu.pompella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] raysession: drop
Date: Fri, 20 Jun 2025 18:57:15 +0000
Message-ID: <418499.patch.c3d9bfff05d6@nixpkgs.nixlore.dev>
In-Reply-To: <418499@nixpkgs.nixlore.dev>
References: <418499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418499/commits/c3d9bfff05d697399ae714dce629f177ddc75373
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe fixes #320429, #323195

Raysession has a required dependency on the unmaintained pyliblo.
Pyliblo is being dropped which requires that raysession be dropped too.

If there is still demand for raysession an alternative is to package
https://github.com/gesellkammer/pyliblo3 which raysession itself
endorses and pinning it to python 3.12.
Pinning is necessary because the current latest release (14.4) depends
on `cgitb` which was removed in python 3.13.
Upstream is aware of the issue and has fixed in master but no release
contains the fix as of now.
---
 .../applications/audio/raysession/default.nix | 72 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-aliases.nix             |  1 +
 3 files changed, 1 insertion(+), 74 deletions(-)
 delete mode 100644 pkgs/applications/audio/raysession/default.nix

diff --git a/pkgs/applications/audio/raysession/default.nix b/pkgs/applications/audio/raysession/default.nix
deleted file mode 100644
index 38c6b78d72d7..000000000000
--- a/pkgs/applications/audio/raysession/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  fetchurl,
-  buildPythonApplication,
-  libjack2,
-  pyliblo,
-  pyqt5,
-  which,
-  bash,
-  qt5,
-}:
-
-buildPythonApplication rec {
-  pname = "raysession";
-  version = "0.14.4";
-
-  src = fetchurl {
-    url = "https://github.com/Houston4444/RaySession/releases/download/v${version}/RaySession-${version}-source.tar.gz";
-    sha256 = "sha256-cr9kqZdqY6Wq+RkzwYxNrb/PLFREKUgWeVNILVUkc7A=";
-  };
-
-  postPatch = ''
-    # Fix installation path of xdg schemas.
-    substituteInPlace Makefile --replace '$(DESTDIR)/' '$(DESTDIR)$(PREFIX)/'
-    # Do not wrap an importable module with a shell script.
-    chmod -x src/daemon/desktops_memory.py
-    chmod -x src/clients/jackpatch/main_loop.py
-  '';
-
-  format = "other";
-
-  nativeBuildInputs = [
-    pyqt5 # pyuic5 and pyrcc5 to build resources.
-    qt5.qttools # lrelease to build translations.
-    which # which to find lrelease.
-    qt5.wrapQtAppsHook
-  ];
-  buildInputs = [
-    libjack2
-    bash
-  ];
-  propagatedBuildInputs = [
-    pyliblo
-    pyqt5
-  ];
-
-  dontWrapQtApps = true; # The program is a python script.
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  makeWrapperArgs = [
-    "--suffix"
-    "LD_LIBRARY_PATH"
-    ":"
-    (lib.makeLibraryPath [ libjack2 ])
-  ];
-
-  postFixup = ''
-    wrapPythonProgramsIn "$out/share/raysession/src" "$out $pythonPath"
-    for file in $out/bin/*; do
-      wrapQtApp "$file"
-    done
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/Houston4444/RaySession";
-    description = "Session manager for Linux musical programs";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ orivej ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9130c143f7c6..194d5e627046 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4233,8 +4233,6 @@ with pkgs;
 
   pywal = with python3Packages; toPythonApplication pywal;
 
-  raysession = python3Packages.callPackage ../applications/audio/raysession { };
-
   remarshal = with python3Packages; toPythonApplication remarshal;
 
   riseup-vpn = qt6Packages.callPackage ../tools/networking/bitmask-vpn {
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 0083ce7d6dcc..a9f37b53a083 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -676,6 +676,7 @@ mapAliases ({
   radio_beam = radio-beam; # added 2023-11-04
   ratelimiter = throw "ratelimiter has been removed, since it is unmaintained and broken"; # added 2023-10-21
   rauth = throw "rauth has beed removed, since it is unmaintained upstream"; # added 2024-07-27
+  raysession = throw "raysession has beed removed, since it has an unmaintained dependency"; # added 2025-06-21
   rdflib-jsonld = throw "rdflib-jsonld is not compatible with rdflib 6"; # added 2021-11-05
   readme_renderer = readme-renderer; # added 2024-01-07
   recaptcha_client = throw "recaptcha_client has been removed since it is no longer maintained"; # added 2023-10-20
