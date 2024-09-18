From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sng: migrate to by-name
Date: Wed, 18 Sep 2024 14:11:39 +0000
Message-ID: <342809.patch.6dd26b15efd0@nixpkgs.nixlore.dev>
In-Reply-To: <342809@nixpkgs.nixlore.dev>
References: <342809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342809/commits/6dd26b15efd08c9ab6c5b15a8fa61620345be59c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sng/package.nix     | 26 ++++++++++++++++++++++++++
 pkgs/tools/graphics/sng/default.nix | 26 --------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 26 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/sn/sng/package.nix
 delete mode 100644 pkgs/tools/graphics/sng/default.nix

diff --git a/pkgs/by-name/sn/sng/package.nix b/pkgs/by-name/sn/sng/package.nix
new file mode 100644
index 000000000000..a8db32128a5e
--- /dev/null
+++ b/pkgs/by-name/sn/sng/package.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchurl, libpng, netpbm }:
+
+stdenv.mkDerivation rec {
+  pname = "sng";
+  version = "1.1.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/sng/sng-${version}.tar.gz";
+    sha256 = "06a6ydvx9xb3vxvrzdrg3hq0rjwwj9ibr7fyyxjxq6qx1j3mb70i";
+  };
+
+  buildInputs = [ libpng ];
+
+  configureFlags = [
+    "--with-rgbtxt=${netpbm.out}/share/netpbm/misc/rgb.txt"
+  ];
+
+  meta = with lib; {
+    description = "Minilanguage designed to represent the entire contents of a PNG file in an editable form";
+    homepage = "https://sng.sourceforge.net/";
+    license = licenses.zlib;
+    maintainers = [ maintainers.dezgeg ];
+    platforms = platforms.unix;
+    mainProgram = "sng";
+  };
+}
diff --git a/pkgs/tools/graphics/sng/default.nix b/pkgs/tools/graphics/sng/default.nix
deleted file mode 100644
index a8db32128a5e..000000000000
--- a/pkgs/tools/graphics/sng/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, stdenv, fetchurl, libpng, netpbm }:
-
-stdenv.mkDerivation rec {
-  pname = "sng";
-  version = "1.1.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/sng/sng-${version}.tar.gz";
-    sha256 = "06a6ydvx9xb3vxvrzdrg3hq0rjwwj9ibr7fyyxjxq6qx1j3mb70i";
-  };
-
-  buildInputs = [ libpng ];
-
-  configureFlags = [
-    "--with-rgbtxt=${netpbm.out}/share/netpbm/misc/rgb.txt"
-  ];
-
-  meta = with lib; {
-    description = "Minilanguage designed to represent the entire contents of a PNG file in an editable form";
-    homepage = "https://sng.sourceforge.net/";
-    license = licenses.zlib;
-    maintainers = [ maintainers.dezgeg ];
-    platforms = platforms.unix;
-    mainProgram = "sng";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97bf23bde3e6..eb4a65ecea65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12473,8 +12473,6 @@ with pkgs;
 
   snet = callPackage ../tools/networking/snet { };
 
-  sng = callPackage ../tools/graphics/sng { };
-
   snmpcheck = callPackage ../tools/networking/snmpcheck { };
 
   snobol4 = callPackage ../development/interpreters/snobol4 { };
