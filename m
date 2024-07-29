From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] rrdtool: move to by-name
Date: Mon, 29 Jul 2024 22:43:23 +0000
Message-ID: <330953.patch.06b591315759@nixpkgs.nixlore.dev>
In-Reply-To: <330953@nixpkgs.nixlore.dev>
References: <330953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330953/commits/06b5913157598d1c496aa3f99f2f98e4f5cf3212
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rr/rrdtool/package.nix | 69 +++++++++++++++++++++++++++++
 pkgs/tools/misc/rrdtool/default.nix | 69 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 -
 3 files changed, 69 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/rr/rrdtool/package.nix
 delete mode 100644 pkgs/tools/misc/rrdtool/default.nix

diff --git a/pkgs/by-name/rr/rrdtool/package.nix b/pkgs/by-name/rr/rrdtool/package.nix
new file mode 100644
index 000000000000..733b981e4247
--- /dev/null
+++ b/pkgs/by-name/rr/rrdtool/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  autoreconfHook,
+  gettext,
+  perl,
+  pkg-config,
+  libxml2,
+  pango,
+  cairo,
+  groff,
+  tcl,
+  darwin,
+}:
+
+perl.pkgs.toPerlModule (
+  stdenv.mkDerivation rec {
+    pname = "rrdtool";
+    version = "1.9.0";
+
+    src = fetchFromGitHub {
+      owner = "oetiker";
+      repo = "rrdtool-1.x";
+      rev = "v${version}";
+      hash = "sha256-CPbSu1mosNlfj2nqiNVH14a5C5njkfvJM8ix3X3aP8E=";
+    };
+
+    # Fix darwin build
+    patches = lib.optional stdenv.isDarwin (fetchpatch {
+      url = "https://github.com/oetiker/rrdtool-1.x/pull/1262.patch";
+      hash = "sha256-aP0rmDlILn6VC8Tg7HpRXbxL9+KD/PRTbXnbQ7HgPEg=";
+    });
+
+    nativeBuildInputs = [
+      pkg-config
+      autoreconfHook
+    ];
+
+    buildInputs =
+      [
+        gettext
+        perl
+        libxml2
+        pango
+        cairo
+        groff
+      ]
+      ++ lib.optionals stdenv.isDarwin [
+        tcl
+        darwin.apple_sdk.frameworks.ApplicationServices
+      ];
+
+    postInstall = ''
+      # for munin and rrdtool support
+      mkdir -p $out/${perl.libPrefix}
+      mv $out/lib/perl/5* $out/${perl.libPrefix}
+    '';
+
+    meta = with lib; {
+      homepage = "https://oss.oetiker.ch/rrdtool/";
+      description = "High performance logging in Round Robin Databases";
+      license = licenses.gpl2Only;
+      platforms = platforms.linux ++ platforms.darwin;
+      maintainers = with maintainers; [ pSub ];
+    };
+  }
+)
diff --git a/pkgs/tools/misc/rrdtool/default.nix b/pkgs/tools/misc/rrdtool/default.nix
deleted file mode 100644
index 733b981e4247..000000000000
--- a/pkgs/tools/misc/rrdtool/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  autoreconfHook,
-  gettext,
-  perl,
-  pkg-config,
-  libxml2,
-  pango,
-  cairo,
-  groff,
-  tcl,
-  darwin,
-}:
-
-perl.pkgs.toPerlModule (
-  stdenv.mkDerivation rec {
-    pname = "rrdtool";
-    version = "1.9.0";
-
-    src = fetchFromGitHub {
-      owner = "oetiker";
-      repo = "rrdtool-1.x";
-      rev = "v${version}";
-      hash = "sha256-CPbSu1mosNlfj2nqiNVH14a5C5njkfvJM8ix3X3aP8E=";
-    };
-
-    # Fix darwin build
-    patches = lib.optional stdenv.isDarwin (fetchpatch {
-      url = "https://github.com/oetiker/rrdtool-1.x/pull/1262.patch";
-      hash = "sha256-aP0rmDlILn6VC8Tg7HpRXbxL9+KD/PRTbXnbQ7HgPEg=";
-    });
-
-    nativeBuildInputs = [
-      pkg-config
-      autoreconfHook
-    ];
-
-    buildInputs =
-      [
-        gettext
-        perl
-        libxml2
-        pango
-        cairo
-        groff
-      ]
-      ++ lib.optionals stdenv.isDarwin [
-        tcl
-        darwin.apple_sdk.frameworks.ApplicationServices
-      ];
-
-    postInstall = ''
-      # for munin and rrdtool support
-      mkdir -p $out/${perl.libPrefix}
-      mv $out/lib/perl/5* $out/${perl.libPrefix}
-    '';
-
-    meta = with lib; {
-      homepage = "https://oss.oetiker.ch/rrdtool/";
-      description = "High performance logging in Round Robin Databases";
-      license = licenses.gpl2Only;
-      platforms = platforms.linux ++ platforms.darwin;
-      maintainers = with maintainers; [ pSub ];
-    };
-  }
-)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0ba6d69d88b..a09fa7932fee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12343,8 +12343,6 @@ with pkgs;
 
   rpmextract = callPackage ../tools/archivers/rpmextract { };
 
-  rrdtool = callPackage ../tools/misc/rrdtool { };
-
   rscw = callPackage ../applications/radio/rscw { };
 
   rset = callPackage ../tools/admin/rset { };
