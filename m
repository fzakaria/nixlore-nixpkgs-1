From: =?utf-8?q?James_=E2=80=98Twey=E2=80=99_Kay?= <twey@twey.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] plover: 4.0.0.dev10 -> 4.0.0rc2
Date: Wed, 09 Oct 2024 15:21:30 +0000
Message-ID: <347513.patch.0bcd40cb4409@nixpkgs.nixlore.dev>
In-Reply-To: <347513@nixpkgs.nixlore.dev>
References: <347513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347513/commits/0bcd40cb44091868eda059b6e6c49c0994148785
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/plover/default.nix | 82 ++++++++++++++---------
 pkgs/top-level/all-packages.nix           |  2 +-
 2 files changed, 50 insertions(+), 34 deletions(-)

diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
index 65161d713f29..299e3660cb9f 100644
--- a/pkgs/applications/misc/plover/default.nix
+++ b/pkgs/applications/misc/plover/default.nix
@@ -1,37 +1,53 @@
-{ lib, fetchFromGitHub, python3Packages, wmctrl, qtbase, mkDerivationWith }:
-
 {
-  stable = throw "plover.stable was removed because it used Python 2. Use plover.dev instead."; # added 2022-06-05
-
-  dev = with python3Packages; mkDerivationWith buildPythonPackage rec {
-    pname = "plover";
-    version = "4.0.0.dev10";
-
-    meta = with lib; {
-      broken = stdenv.hostPlatform.isDarwin;
-      description = "OpenSteno Plover stenography software";
-      maintainers = with maintainers; [ twey kovirobi ];
-      license     = licenses.gpl2;
-    };
-
-    src = fetchFromGitHub {
-      owner = "openstenoproject";
-      repo = "plover";
-      rev = "v${version}";
-      sha256 = "sha256-oJ7+R3ZWhUbNTTAw1AfMg2ur8vW1XEbsa5FgSTam1Ns=";
-    };
-
-    # I'm not sure why we don't find PyQt5 here but there's a similar
-    # sed on many of the platforms Plover builds for
-    postPatch = "sed -i /PyQt5/d setup.cfg";
-
-    nativeCheckInputs           = [ pytest mock ];
-    propagatedBuildInputs = [ babel pyqt5 xlib pyserial appdirs wcwidth setuptools ];
-
-    dontWrapQtApps = true;
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  mkDerivationWith,
+}:
+with python3Packages; mkDerivationWith buildPythonPackage rec {
+  pname = "plover";
+  version = "4.0.0rc2";
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  meta = with lib; {
+    broken = stdenv.hostPlatform.isDarwin;
+    description = "OpenSteno Plover stenography software";
+    maintainers = with maintainers; [
+      twey
+      kovirobi
+    ];
+    license = licenses.gpl2;
+  };
 
-    preFixup = ''
-      makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-    '';
+  src = fetchFromGitHub {
+    owner = "openstenoproject";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-rmMec/BbvOJ92u8Tmp3Kv2YezzJxB/L8UrDntTDSKj4=";
   };
+
+  # I'm not sure why we don't find PyQt5 here but there's a similar
+  # sed on many of the platforms Plover builds for
+  postPatch = "sed -i /PyQt5/d setup.cfg";
+
+  nativeCheckInputs = [
+    pytest
+    mock
+  ];
+  propagatedBuildInputs = [
+    babel
+    pyqt5
+    xlib
+    pyserial
+    appdirs
+    wcwidth
+    rtf-tokenize
+    plover-stroke
+  ];
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89f44b0675e7..0b1dce51860b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31986,7 +31986,7 @@ with pkgs;
 
   plex-mpv-shim = python3Packages.callPackage ../applications/video/plex-mpv-shim { };
 
-  plover = recurseIntoAttrs (libsForQt5.callPackage ../applications/misc/plover { });
+  plover = libsForQt5.callPackage ../applications/misc/plover { };
 
   plugdata = callPackage ../applications/audio/plugdata { };
 
