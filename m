From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] asio: move to by-name
Date: Fri, 06 Jun 2025 09:54:09 +0000
Message-ID: <414478.patch.3363ffb29fd9@nixpkgs.nixlore.dev>
In-Reply-To: <414478@nixpkgs.nixlore.dev>
References: <414478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414478/commits/3363ffb29fd9a190964c10ec97f027150164ddcb
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asio/package.nix            | 29 +++++++++++++++++++
 pkgs/development/libraries/asio/default.nix |  9 ------
 pkgs/development/libraries/asio/generic.nix | 32 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 4 files changed, 29 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/as/asio/package.nix
 delete mode 100644 pkgs/development/libraries/asio/default.nix
 delete mode 100644 pkgs/development/libraries/asio/generic.nix

diff --git a/pkgs/by-name/as/asio/package.nix b/pkgs/by-name/as/asio/package.nix
new file mode 100644
index 000000000000..b03afc10624b
--- /dev/null
+++ b/pkgs/by-name/as/asio/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  boost,
+  openssl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "asio";
+  version = "1.24.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/asio/asio-${version}.tar.bz2";
+    hash = "sha256-iXaBLCShGGAPb88HGiBgZjCmmv5MCr7jsN6lKOaCxYU=";
+  };
+
+  propagatedBuildInputs = [ boost ];
+
+  buildInputs = [ openssl ];
+
+  meta = with lib; {
+    homepage = "http://asio.sourceforge.net/";
+    description = "Cross-platform C++ library for network and low-level I/O programming";
+    license = licenses.boost;
+    broken = stdenv.hostPlatform.isDarwin && lib.versionOlder version "1.16.1";
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/asio/default.nix b/pkgs/development/libraries/asio/default.nix
deleted file mode 100644
index 5508f848cc68..000000000000
--- a/pkgs/development/libraries/asio/default.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{ callPackage, ... }@args:
-
-callPackage ./generic.nix (
-  args
-  // {
-    version = "1.24.0";
-    sha256 = "sha256-iXaBLCShGGAPb88HGiBgZjCmmv5MCr7jsN6lKOaCxYU=";
-  }
-)
diff --git a/pkgs/development/libraries/asio/generic.nix b/pkgs/development/libraries/asio/generic.nix
deleted file mode 100644
index d3ab8aa40038..000000000000
--- a/pkgs/development/libraries/asio/generic.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  boost,
-  openssl,
-  version,
-  sha256,
-  ...
-}:
-
-stdenv.mkDerivation {
-  pname = "asio";
-  inherit version;
-
-  src = fetchurl {
-    url = "mirror://sourceforge/asio/asio-${version}.tar.bz2";
-    inherit sha256;
-  };
-
-  propagatedBuildInputs = [ boost ];
-
-  buildInputs = [ openssl ];
-
-  meta = with lib; {
-    homepage = "http://asio.sourceforge.net/";
-    description = "Cross-platform C++ library for network and low-level I/O programming";
-    license = licenses.boost;
-    broken = stdenv.hostPlatform.isDarwin && lib.versionOlder version "1.16.1";
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3cc8d77307c0..b8c57614c51d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6850,8 +6850,6 @@ with pkgs;
 
   argparse-manpage = with python3Packages; toPythonApplication argparse-manpage;
 
-  asio = callPackage ../development/libraries/asio { };
-
   aspell = callPackage ../development/libraries/aspell { };
 
   aspellDicts = recurseIntoAttrs (callPackages ../development/libraries/aspell/dictionaries.nix { });
