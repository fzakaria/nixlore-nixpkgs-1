From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] isc-cron: migrate to by-name
Date: Fri, 23 Aug 2024 02:55:12 +0000
Message-ID: <336670.patch.74ffb29e9035@nixpkgs.nixlore.dev>
In-Reply-To: <336670@nixpkgs.nixlore.dev>
References: <336670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336670/commits/74ffb29e9035ace93e5281b550eeda2a410d7d85
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isc-cron/package.nix | 49 ++++++++++++++++++++++++++++
 pkgs/tools/system/cron/default.nix   | 49 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 +-
 3 files changed, 50 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/is/isc-cron/package.nix
 delete mode 100644 pkgs/tools/system/cron/default.nix

diff --git a/pkgs/by-name/is/isc-cron/package.nix b/pkgs/by-name/is/isc-cron/package.nix
new file mode 100644
index 000000000000..8f8421781e36
--- /dev/null
+++ b/pkgs/by-name/is/isc-cron/package.nix
@@ -0,0 +1,49 @@
+{lib, stdenv, fetchurl, vim, sendmailPath ? "/usr/sbin/sendmail"}:
+
+stdenv.mkDerivation rec {
+  pname = "cron";
+  version = "4.1";
+
+  src = fetchurl {
+    url = "ftp://ftp.isc.org/isc/cron/cron_${version}.shar";
+    sha256 = "16n3dras4b1jh7g958nz1k54pl9pg5fwb3fvjln8z67varvq6if4";
+  };
+
+  unpackCmd = "(mkdir cron && cd cron && sh $curSrc)";
+
+  hardeningEnable = [ "pie" ];
+
+  preBuild = ''
+    # do not set sticky bit in /nix/store
+    substituteInPlace Makefile --replace ' -o root' ' ' --replace 111 755 --replace 4755 0755
+    # do not strip during install, broken on cross and we'll do ourselves as needed
+    substituteInPlace Makefile --replace ' -s cron' ' cron'
+    makeFlags="DESTROOT=$out CC=$CC"
+
+    # We want to ignore the $glibc/include/paths.h definition of
+    # sendmail path.
+    # Also set a usable default PATH (#16518).
+    cat >> pathnames.h <<__EOT__
+    #undef _PATH_SENDMAIL
+    #define _PATH_SENDMAIL "${sendmailPath}"
+
+    #undef _PATH_VI
+    #define _PATH_VI "${vim}/bin/vim"
+
+    #undef _PATH_DEFPATH
+    #define _PATH_DEFPATH "/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin"
+    __EOT__
+
+    # Implicit saved uids do not work here due to way NixOS uses setuid wrappers
+    # (#16518).
+    echo "#undef HAVE_SAVED_UIDS" >> externs.h
+  '';
+
+  preInstall = "mkdir -p $out/bin $out/sbin $out/share/man/man1 $out/share/man/man5 $out/share/man/man8";
+
+  meta = with lib; {
+    description = "Daemon for running commands at specific times (Vixie Cron)";
+    license = licenses.bsd0;
+    platforms = with platforms; linux ++ darwin;
+  };
+}
diff --git a/pkgs/tools/system/cron/default.nix b/pkgs/tools/system/cron/default.nix
deleted file mode 100644
index 8f8421781e36..000000000000
--- a/pkgs/tools/system/cron/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{lib, stdenv, fetchurl, vim, sendmailPath ? "/usr/sbin/sendmail"}:
-
-stdenv.mkDerivation rec {
-  pname = "cron";
-  version = "4.1";
-
-  src = fetchurl {
-    url = "ftp://ftp.isc.org/isc/cron/cron_${version}.shar";
-    sha256 = "16n3dras4b1jh7g958nz1k54pl9pg5fwb3fvjln8z67varvq6if4";
-  };
-
-  unpackCmd = "(mkdir cron && cd cron && sh $curSrc)";
-
-  hardeningEnable = [ "pie" ];
-
-  preBuild = ''
-    # do not set sticky bit in /nix/store
-    substituteInPlace Makefile --replace ' -o root' ' ' --replace 111 755 --replace 4755 0755
-    # do not strip during install, broken on cross and we'll do ourselves as needed
-    substituteInPlace Makefile --replace ' -s cron' ' cron'
-    makeFlags="DESTROOT=$out CC=$CC"
-
-    # We want to ignore the $glibc/include/paths.h definition of
-    # sendmail path.
-    # Also set a usable default PATH (#16518).
-    cat >> pathnames.h <<__EOT__
-    #undef _PATH_SENDMAIL
-    #define _PATH_SENDMAIL "${sendmailPath}"
-
-    #undef _PATH_VI
-    #define _PATH_VI "${vim}/bin/vim"
-
-    #undef _PATH_DEFPATH
-    #define _PATH_DEFPATH "/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin"
-    __EOT__
-
-    # Implicit saved uids do not work here due to way NixOS uses setuid wrappers
-    # (#16518).
-    echo "#undef HAVE_SAVED_UIDS" >> externs.h
-  '';
-
-  preInstall = "mkdir -p $out/bin $out/sbin $out/share/man/man1 $out/share/man/man5 $out/share/man/man8";
-
-  meta = with lib; {
-    description = "Daemon for running commands at specific times (Vixie Cron)";
-    license = licenses.bsd0;
-    platforms = with platforms; linux ++ darwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bef93fba0cb7..6edebd0cbeb4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6902,7 +6902,7 @@ with pkgs;
 
   cromfs = callPackage ../tools/archivers/cromfs { };
 
-  cron = callPackage ../tools/system/cron { };
+  cron = isc-cron;
 
   ctlptl = callPackage ../development/tools/ctlptl { };
 
