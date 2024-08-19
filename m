From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] hwinfo: move package to by-name
Date: Mon, 19 Aug 2024 20:36:59 +0000
Message-ID: <335909.patch.b0511aa2a58c@nixpkgs.nixlore.dev>
In-Reply-To: <335909@nixpkgs.nixlore.dev>
References: <335909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335909/commits/b0511aa2a58c7cb2e63cd814e231ecae733439a2
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwinfo/package.nix   | 68 +++++++++++++++++++++++++++
 pkgs/tools/system/hwinfo/default.nix | 70 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 68 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/hw/hwinfo/package.nix
 delete mode 100644 pkgs/tools/system/hwinfo/default.nix

diff --git a/pkgs/by-name/hw/hwinfo/package.nix b/pkgs/by-name/hw/hwinfo/package.nix
new file mode 100644
index 000000000000..c1e8ceb25304
--- /dev/null
+++ b/pkgs/by-name/hw/hwinfo/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  flex,
+  libuuid,
+  libx86emu,
+  perl,
+  kmod,
+  systemdMinimal,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "hwinfo";
+  version = "23.2";
+
+  src = fetchFromGitHub {
+    owner = "opensuse";
+    repo = "hwinfo";
+    rev = version;
+    hash = "sha256-YAhsnE1DJ5UlYAuhDxS/5IpfIJB6DrhCT3E0YiKENjU=";
+  };
+
+  nativeBuildInputs = [ flex ];
+
+  buildInputs = [
+    libuuid
+    libx86emu
+    perl
+  ];
+
+  postPatch = ''
+    # VERSION and changelog are usually generated using Git
+    # unless HWINFO_VERSION is defined (see Makefile)
+    export HWINFO_VERSION="${version}"
+    sed -i 's|^\(TARGETS\s*=.*\)\<changelog\>\(.*\)$|\1\2|g' Makefile
+
+    substituteInPlace Makefile --replace "/sbin" "/bin" --replace "/usr/" "/"
+    substituteInPlace src/isdn/cdb/Makefile --replace "lex isdn_cdb.lex" "flex isdn_cdb.lex"
+    substituteInPlace hwinfo.pc.in --replace "prefix=/usr" "prefix=$out"
+
+    # replace absolute paths with relative, we will prefix PATH later
+    substituteInPlace src/hd/hd_int.h \
+      --replace-fail "/sbin/modprobe" "${kmod}/bin/modprobe" \
+      --replace-fail "/sbin/rmmod" "${kmod}/bin/rmmod" \
+      --replace-fail "/usr/bin/udevinfo" "${systemdMinimal}/bin/udevinfo" \
+      --replace-fail "/usr/bin/udevadm" "${systemdMinimal}/bin/udevadm"
+
+    # check for leftover references to FHS binaries.
+    if grep /sbin /usr/bin src/hd/hd_int.h
+    then
+      echo "Santity check failed. The above lines should be replaced in src/hd/hd_int.h"
+      exit 1
+    fi
+  '';
+
+  makeFlags = [ "LIBDIR=/lib" ];
+
+  installFlags = [ "DESTDIR=$(out)" ];
+
+  meta = with lib; {
+    description = "Hardware detection tool from openSUSE";
+    license = licenses.gpl2Only;
+    homepage = "https://github.com/openSUSE/hwinfo";
+    maintainers = with maintainers; [ bobvanderlinden ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/system/hwinfo/default.nix b/pkgs/tools/system/hwinfo/default.nix
deleted file mode 100644
index 7798a5903e97..000000000000
--- a/pkgs/tools/system/hwinfo/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  flex,
-  libuuid,
-  libx86emu,
-  perl,
-  kmod,
-  systemdMinimal,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "hwinfo";
-  version = "23.2";
-
-  src = fetchFromGitHub {
-    owner = "opensuse";
-    repo = "hwinfo";
-    rev = version;
-    hash = "sha256-YAhsnE1DJ5UlYAuhDxS/5IpfIJB6DrhCT3E0YiKENjU=";
-  };
-
-  nativeBuildInputs = [
-    flex
-  ];
-
-  buildInputs = [
-    libuuid
-    libx86emu
-    perl
-  ];
-
-  postPatch = ''
-    # VERSION and changelog are usually generated using Git
-    # unless HWINFO_VERSION is defined (see Makefile)
-    export HWINFO_VERSION="${version}"
-    sed -i 's|^\(TARGETS\s*=.*\)\<changelog\>\(.*\)$|\1\2|g' Makefile
-
-    substituteInPlace Makefile --replace "/sbin" "/bin" --replace "/usr/" "/"
-    substituteInPlace src/isdn/cdb/Makefile --replace "lex isdn_cdb.lex" "flex isdn_cdb.lex"
-    substituteInPlace hwinfo.pc.in --replace "prefix=/usr" "prefix=$out"
-
-    # replace absolute paths with relative, we will prefix PATH later
-    substituteInPlace src/hd/hd_int.h \
-      --replace-fail "/sbin/modprobe" "${kmod}/bin/modprobe" \
-      --replace-fail "/sbin/rmmod" "${kmod}/bin/rmmod" \
-      --replace-fail "/usr/bin/udevinfo" "${systemdMinimal}/bin/udevinfo" \
-      --replace-fail "/usr/bin/udevadm" "${systemdMinimal}/bin/udevadm"
-
-    # check for leftover references to FHS binaries.
-    if grep /sbin /usr/bin src/hd/hd_int.h
-    then
-      echo "Santity check failed. The above lines should be replaced in src/hd/hd_int.h"
-      exit 1
-    fi
-  '';
-
-  makeFlags = [ "LIBDIR=/lib" ];
-
-  installFlags = [ "DESTDIR=$(out)" ];
-
-  meta = with lib; {
-    description = "Hardware detection tool from openSUSE";
-    license = licenses.gpl2Only;
-    homepage = "https://github.com/openSUSE/hwinfo";
-    maintainers = with maintainers; [ bobvanderlinden ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aba3cf0100fc..9f76a0e4a078 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8813,8 +8813,6 @@ with pkgs;
 
   humanfriendly = with python3Packages; toPythonApplication humanfriendly;
 
-  hwinfo = callPackage ../tools/system/hwinfo { };
-
   hw-probe = perlPackages.callPackage ../tools/system/hw-probe { };
 
   hybridreverb2 = callPackage ../applications/audio/hybridreverb2 { };
