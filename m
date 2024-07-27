From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.xsser: drop
Date: Sat, 27 Jul 2024 21:12:11 +0000
Message-ID: <330509.patch.8b0e9cecce44@nixpkgs.nixlore.dev>
In-Reply-To: <330509@nixpkgs.nixlore.dev>
References: <330509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330509/commits/8b0e9cecce44bf0395af2d31caf4464f96644a51
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xsser
---
 pkgs/tools/security/xsser/default.nix | 61 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 -
 pkgs/top-level/python-aliases.nix     |  1 +
 3 files changed, 1 insertion(+), 63 deletions(-)
 delete mode 100644 pkgs/tools/security/xsser/default.nix

diff --git a/pkgs/tools/security/xsser/default.nix b/pkgs/tools/security/xsser/default.nix
deleted file mode 100644
index c1d93c03f7e4..000000000000
--- a/pkgs/tools/security/xsser/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib, buildPythonApplication, fetchFromGitHub, wrapGAppsHook3, gobject-introspection, gtk3, pango
-, pillow, pycurl, beautifulsoup4, pygeoip, pygobject3, cairocffi, selenium }:
-
-buildPythonApplication rec {
-  pname = "xsser";
-  version = "1.8.4";
-
-  src = fetchFromGitHub {
-    owner = "epsylon";
-    repo = pname;
-    rev = "478242e6d8e1ca921e0ba8fa59b50106fa2f7312";
-    sha256 = "MsQu/r1C6uXawpuVTuBGhWNqCSZ9S2DIx15Lpo7L4RI=";
-  };
-
-  postPatch = ''
-    # Replace relative path with absolute store path
-    find . -type f -exec sed -i "s|core/fuzzing/user-agents.txt|$out/share/xsser/fuzzing/user-agents.txt|g" {} +
-
-    # Replace absolute path references with store paths
-    substituteInPlace core/main.py --replace /usr $out
-    substituteInPlace gtk/xsser.desktop --replace /usr $out
-    substituteInPlace setup.py --replace /usr/share share
-  '';
-
-  nativeBuildInputs = [ wrapGAppsHook3 gobject-introspection ];
-
-  buildInputs = [
-    gtk3
-    pango
-  ];
-
-  propagatedBuildInputs = [
-    pillow
-    pycurl
-    beautifulsoup4
-    pygeoip
-    pygobject3
-    cairocffi
-    selenium
-  ];
-
-  # Project has no tests
-  doCheck = false;
-
-  dontWrapGApps = true;
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  postInstall = ''
-    install -D core/fuzzing/user-agents.txt $out/share/xsser/fuzzing/user-agents.txt
-  '';
-
-  meta = with lib; {
-    description = "Automatic framework to detect, exploit and report XSS vulnerabilities in web-based applications";
-    mainProgram = "xsser";
-    homepage = "https://xsser.03c8.net/";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ emilytrau ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5f26904cc3a..b3f168210d99 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39834,8 +39834,6 @@ with pkgs;
 
   xsane = callPackage ../applications/graphics/sane/xsane.nix { };
 
-  xsser = python3Packages.callPackage ../tools/security/xsser { };
-
   xsw = callPackage ../applications/misc/xsw {
     # Enable the next line to use this in terminal.
     # Note that it requires sixel capable terminals such as mlterm
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c0da332dd264..e361c3ec83bd 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -618,6 +618,7 @@ mapAliases ({
   xapp = python-xapp; # added 2024-07-19
   xenomapper = throw "xenomapper was moved to pkgs.xenomapper"; # added 2021-12-31
   XlsxWriter = xlsxwriter; # added 2023-02-19
+  xsser = "xsser has been removed because it was unmaintained and relies on a archived project"; # added 2024-07-27
   Yapsy = yapsy; # added 2023-02-19
   yanc  = throw "yanc has been removed because it relies on nose"; # added 2024-07-27
   z3 = z3-solver; # added 2023-12-03
