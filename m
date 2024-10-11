From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmod-blacklist-ubuntu: 30+20230519-1ubuntu3 -> 31+20240202-2ubuntu8
Date: Fri, 11 Oct 2024 13:33:40 +0000
Message-ID: <347927.patch.d15cb70a346e@nixpkgs.nixlore.dev>
In-Reply-To: <347927@nixpkgs.nixlore.dev>
References: <347927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347927/commits/d15cb70a346e0087238449a044018b7eb31c2860
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../km/kmod-blacklist-ubuntu/package.nix      | 38 +++++++++++++++++++
 .../linux/kmod-blacklist-ubuntu/default.nix   | 38 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 38 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/km/kmod-blacklist-ubuntu/package.nix
 delete mode 100644 pkgs/os-specific/linux/kmod-blacklist-ubuntu/default.nix

diff --git a/pkgs/by-name/km/kmod-blacklist-ubuntu/package.nix b/pkgs/by-name/km/kmod-blacklist-ubuntu/package.nix
new file mode 100644
index 000000000000..b127caff4e53
--- /dev/null
+++ b/pkgs/by-name/km/kmod-blacklist-ubuntu/package.nix
@@ -0,0 +1,38 @@
+{ lib, stdenv, fetchurl }:
+
+let
+  version = "31+20240202-2ubuntu8"; # Oriole 2024-10-03
+
+in stdenv.mkDerivation {
+  pname = "kmod-blacklist";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://launchpad.net/ubuntu/+archive/primary/+files/kmod_${version}.debian.tar.xz";
+    hash = "sha256-i4XdCRedZIzMBbZL305enz8OAso3X14pdzNIITqK5hE=";
+  };
+
+  installPhase = ''
+    mkdir "$out"
+    for f in modprobe.d/*.conf; do
+      echo "''\n''\n## file: "`basename "$f"`"''\n''\n" >> "$out"/modprobe.conf
+      cat "$f" >> "$out"/modprobe.conf
+      # https://bugs.launchpad.net/ubuntu/+source/kmod/+bug/1475945
+      sed -i '/^blacklist i2c_i801/d' $out/modprobe.conf
+    done
+
+    substituteInPlace "$out"/modprobe.conf \
+      --replace /sbin/lsmod /run/booted-system/sw/bin/lsmod \
+      --replace /sbin/rmmod /run/booted-system/sw/bin/rmmod \
+      --replace /sbin/modprobe /run/booted-system/sw/bin/modprobe \
+      --replace " grep " " /run/booted-system/sw/bin/grep " \
+      --replace " xargs " " /run/booted-system/sw/bin/xargs "
+  '';
+
+  meta = with lib; {
+    homepage = "https://launchpad.net/ubuntu/+source/kmod";
+    description = "Linux kernel module blacklists from Ubuntu";
+    platforms = platforms.linux;
+    license = with licenses; [ gpl2Plus lgpl21Plus ];
+  };
+}
diff --git a/pkgs/os-specific/linux/kmod-blacklist-ubuntu/default.nix b/pkgs/os-specific/linux/kmod-blacklist-ubuntu/default.nix
deleted file mode 100644
index 464b77ce969e..000000000000
--- a/pkgs/os-specific/linux/kmod-blacklist-ubuntu/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib, stdenv, fetchurl }:
-
-let
-  version = "30+20230519-1ubuntu3"; # mantic 2023-08-26
-
-in stdenv.mkDerivation {
-  pname = "kmod-blacklist";
-  inherit version;
-
-  src = fetchurl {
-    url = "https://launchpad.net/ubuntu/+archive/primary/+files/kmod_${version}.debian.tar.xz";
-    hash = "sha256-VGw1/rUjl9/j6026ut0dvC0/8maAAz8umb0D3YGf8p4=";
-  };
-
-  installPhase = ''
-    mkdir "$out"
-    for f in modprobe.d/*.conf; do
-      echo "''\n''\n## file: "`basename "$f"`"''\n''\n" >> "$out"/modprobe.conf
-      cat "$f" >> "$out"/modprobe.conf
-      # https://bugs.launchpad.net/ubuntu/+source/kmod/+bug/1475945
-      sed -i '/^blacklist i2c_i801/d' $out/modprobe.conf
-    done
-
-    substituteInPlace "$out"/modprobe.conf \
-      --replace /sbin/lsmod /run/booted-system/sw/bin/lsmod \
-      --replace /sbin/rmmod /run/booted-system/sw/bin/rmmod \
-      --replace /sbin/modprobe /run/booted-system/sw/bin/modprobe \
-      --replace " grep " " /run/booted-system/sw/bin/grep " \
-      --replace " xargs " " /run/booted-system/sw/bin/xargs "
-  '';
-
-  meta = with lib; {
-    homepage = "https://launchpad.net/ubuntu/+source/kmod";
-    description = "Linux kernel module blacklists from Ubuntu";
-    platforms = platforms.linux;
-    license = with licenses; [ gpl2Plus lgpl21Plus ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fff5e8a232b1..83e59da81bfb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26045,8 +26045,6 @@ with pkgs;
 
   kmod = callPackage ../os-specific/linux/kmod { };
 
-  kmod-blacklist-ubuntu = callPackage ../os-specific/linux/kmod-blacklist-ubuntu { };
-
   kmod-debian-aliases = callPackage ../os-specific/linux/kmod-debian-aliases { };
 
   libcap = callPackage ../os-specific/linux/libcap { };
