From: "Matt Melling" <mattmelling@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] hamlib_4-wsjtx: init at 4.3.1
Date: Mon, 06 Nov 2023 18:53:53 +0000
Message-ID: <265897.patch.197abb7502f7@nixpkgs.nixlore.dev>
In-Reply-To: <265897@nixpkgs.nixlore.dev>
References: <265897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265897/commits/197abb7502f76e7b4a0a42a7dccedc29da3558e1
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hamlib/wsjtx.nix | 78 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  1 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/libraries/hamlib/wsjtx.nix

diff --git a/pkgs/development/libraries/hamlib/wsjtx.nix b/pkgs/development/libraries/hamlib/wsjtx.nix
new file mode 100644
index 000000000000..7d70a2430dd8
--- /dev/null
+++ b/pkgs/development/libraries/hamlib/wsjtx.nix
@@ -0,0 +1,78 @@
+{ lib
+, stdenv
+, fetchgit
+, autoreconfHook
+, perl
+, swig
+, gd
+, ncurses
+, python3
+, libxml2
+, tcl
+, libusb1
+, pkg-config
+, boost
+, libtool
+, perlPackages
+, pythonBindings ? true
+, tclBindings ? true
+, perlBindings ? stdenv.buildPlatform == stdenv.hostPlatform
+, buildPackages
+}:
+
+let
+  version = "4.3.1";
+in stdenv.mkDerivation {
+  pname = "hamlib";
+  version = "${version}-wsjtx";
+
+  src = fetchgit {
+    url = "git://git.code.sf.net/u/bsomervi/hamlib";
+    rev = version;
+    hash = "sha256-aXQjB49GBVz9rY67VXHLMmLM1l4ZR53By4XroenSvak=";
+  };
+
+  strictDeps = true;
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [
+    autoreconfHook
+    swig
+    pkg-config
+    libtool
+  ] ++ lib.optionals pythonBindings [ python3 ]
+    ++ lib.optionals tclBindings [ tcl ]
+    ++ lib.optionals perlBindings [ perl ];
+
+  buildInputs = [
+    gd
+    libxml2
+    libusb1
+    boost
+  ] ++ lib.optionals pythonBindings [ python3 ncurses ]
+    ++ lib.optionals tclBindings [ tcl ];
+
+
+  configureFlags = [
+    "CC_FOR_BUILD=${stdenv.cc.targetPrefix}cc"
+  ] ++ lib.optionals perlBindings [ "--with-perl-binding" ]
+    ++ lib.optionals tclBindings [ "--with-tcl-binding" "--with-tcl=${tcl}/lib/" ]
+    ++ lib.optionals pythonBindings [ "--with-python-binding" ];
+
+  meta = with lib; {
+    description = "WSJT-X fork of the runtime library to control radio transceivers and receivers";
+    longDescription = ''
+    Hamlib provides a standardized programming interface that applications
+    can use to send the appropriate commands to a radio.
+
+    Also included in the package is a simple radio control program 'rigctl',
+    which lets one control a radio transceiver or receiver, either from
+    command line interface or in a text-oriented interactive interface.
+
+    This package is the fork used by WSJT-X and related applications.
+    '';
+    license = with licenses; [ gpl2Plus lgpl2Plus ];
+    homepage = "https://hamlib.sourceforge.net";
+    maintainers = with maintainers; [ melling ];
+    platforms = with platforms; unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1849c4f85cc6..b039a0c20aeb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22014,6 +22014,7 @@ with pkgs;
   hamlib = hamlib_3;
   hamlib_3 = callPackage ../development/libraries/hamlib { };
   hamlib_4 = callPackage ../development/libraries/hamlib/4.nix { };
+  hamlib_4-wsjtx = callPackage ../development/libraries/hamlib/wsjtx.nix { };
 
   heimdal = callPackage ../development/libraries/kerberos/heimdal.nix {
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security SystemConfiguration;
