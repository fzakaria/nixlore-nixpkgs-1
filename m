From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regina: 3.9.1 -> 3.9.5; move to by-name
Date: Fri, 08 Dec 2023 23:43:57 +0000
Message-ID: <273039.patch.bd32c8f88d4d@nixpkgs.nixlore.dev>
In-Reply-To: <273039@nixpkgs.nixlore.dev>
References: <273039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273039/commits/bd32c8f88d4dbdd147dcecec8cdcabbfb887ffee
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regina/package.nix            | 28 +++++++++++++++++++
 .../interpreters/regina/default.nix           | 24 ----------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 28 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/re/regina/package.nix
 delete mode 100644 pkgs/development/interpreters/regina/default.nix

diff --git a/pkgs/by-name/re/regina/package.nix b/pkgs/by-name/re/regina/package.nix
new file mode 100644
index 000000000000..7480ade5413c
--- /dev/null
+++ b/pkgs/by-name/re/regina/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, stdenv
+, fetchurl
+, ncurses
+}:
+
+stdenv.mkDerivation rec {
+  pname = "regina-rexx";
+  version = "3.9.5";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/regina-rexx/regina-rexx/${version}/${pname}-${version}.tar.gz";
+    hash = "sha256-COmpBhvuADjPtFRG3iB2b/2uUO6jf2ZCRG7E5zoqvFE=";
+  };
+
+  buildInputs = [ ncurses ];
+
+  configureFlags = [
+    "--libdir=$(out)/lib"
+  ];
+
+  meta = with lib; {
+    description = "REXX interpreter";
+    maintainers = [ maintainers.raskin ];
+    platforms = platforms.unix;
+    license = licenses.lgpl2;
+  };
+}
diff --git a/pkgs/development/interpreters/regina/default.nix b/pkgs/development/interpreters/regina/default.nix
deleted file mode 100644
index 79258d2cc0fa..000000000000
--- a/pkgs/development/interpreters/regina/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, stdenv, fetchurl, ncurses }:
-
-stdenv.mkDerivation rec {
-  pname = "Regina-REXX";
-  version = "3.9.1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/regina-rexx/regina-rexx/${version}/${pname}-${version}.tar.gz";
-    sha256 = "1vpksnjmg6y5zag9li6sxqxj2xapgalfz8krfxgg49vyk0kdy4sx";
-  };
-
-  buildInputs = [ ncurses ];
-
-  configureFlags = [
-    "--libdir=$(out)/lib"
-  ];
-
-  meta = with lib; {
-    description = "REXX interpreter";
-    maintainers = [ maintainers.raskin ];
-    platforms = platforms.linux;
-    license = licenses.lgpl2;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a93e1c3f78df..637fd2a389db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17984,8 +17984,6 @@ with pkgs;
 
   regextester = callPackage ../applications/misc/regextester { };
 
-  regina = callPackage ../development/interpreters/regina { };
-
   inherit (ocamlPackages) reason;
 
   buildRubyGem = callPackage ../development/ruby-modules/gem {
