From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] indi-full: 2.0.8 -> 2.0.9, small cleanup
Date: Mon, 26 Aug 2024 21:26:10 +0000
Message-ID: <337562.patch.e441308cac22@nixpkgs.nixlore.dev>
In-Reply-To: <337562@nixpkgs.nixlore.dev>
References: <337562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337562/commits/e441308cac22af98cf6fdd9c275b551268008579
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../astronomy/indilib/indi-3rdparty.nix       | 50 +++++++++++--------
 1 file changed, 30 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
index 6d19253bcce3..50ec95ee2f8f 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
@@ -24,6 +24,7 @@
   libexif,
   libftdi1,
   libgphoto2,
+  libgpiod_1,
   libpng,
   libraw,
   ninja,
@@ -44,7 +45,7 @@ let
     owner = "indilib";
     repo = "indi-3rdparty";
     rev = "v${indilib.version}";
-    hash = "sha256-0M+k3A2Lw9EU9V5bX9dGztmdcJzc71XQZv8srmY5NmY=";
+    hash = "sha256-RhtdhMvseQUUFcKDuR1N5qc/86IxmQ/7owpjT+qweqc=";
   };
 
   buildIndi3rdParty =
@@ -217,7 +218,7 @@ let
     pname = "libfishcamp";
 
     postPatch = ''
-      substituteInPlace CMakeLists.txt --replace "/lib/firmware" "lib/firmware"
+      substituteInPlace CMakeLists.txt --replace-fail "/lib/firmware" "lib/firmware"
     '';
 
     buildInputs = [
@@ -327,7 +328,7 @@ let
 
     postPatch = ''
       substituteInPlace CMakeLists.txt \
-        --replace "set (PK_DATADIR /usr/share/pktriggercord)" "set (PK_DATADIR $out/share/pkgtriggercord)"
+        --replace-fail "set (PK_DATADIR /usr/share/pktriggercord)" "set (PK_DATADIR $out/share/pkgtriggercord)"
     '';
 
     buildInputs = [ indilib ];
@@ -342,7 +343,7 @@ let
     pname = "libplayerone";
     postPatch = ''
       substituteInPlace 99-player_one_astronomy.rules \
-        --replace "/bin/echo" "${coreutils}/bin/echo" \
+        --replace-fail "/bin/echo" "${coreutils}/bin/echo" \
         --replace "/bin/sh" "${bash}/bin/sh"
     '';
 
@@ -362,14 +363,13 @@ let
     pname = "libqhy";
 
     postPatch = ''
-      sed -ie 's/LIBQHY_SOVERSION "24"/LIBQHY_SOVERSION "20"/' CMakeLists.txt
-      substituteInPlace CMakeLists.txt \
+      substituteInPlace --replace-fail CMakeLists.txt \
         --replace "/lib/firmware" "lib/firmware"
 
       substituteInPlace 85-qhyccd.rules \
-        --replace "/sbin/fxload" "${fxload}/sbin/fxload" \
-        --replace "/lib/firmware" "$out/lib/firmware" \
-        --replace "/bin/sleep" "${coreutils}/bin/sleep"
+        --replace-fail "/sbin/fxload" "${fxload}/sbin/fxload" \
+        --replace-fail "/lib/firmware" "$out/lib/firmware" \
+        --replace-fail "/bin/sleep" "${coreutils}/bin/sleep"
 
       sed -e 's|-D $env{DEVNAME}|-p $env{BUSNUM},$env{DEVNUM}|' -i 85-qhyccd.rules
     '';
@@ -418,10 +418,10 @@ let
     pname = "libsbig";
 
     postPatch = ''
-      substituteInPlace CMakeLists.txt --replace "/lib/firmware" "lib/firmware"
+      substituteInPlace CMakeLists.txt --replace-fail "/lib/firmware" "lib/firmware"
       substituteInPlace 51-sbig-debian.rules \
-        --replace "/sbin/fxload" "${fxload}/sbin/fxload" \
-        --replace "/lib/firmware" "$out/lib/firmware"
+        --replace-fail "/sbin/fxload" "${fxload}/sbin/fxload" \
+        --replace-fail "/lib/firmware" "$out/lib/firmware"
 
       sed -e 's|-D $env{DEVNAME}|-p $env{BUSNUM},$env{DEVNUM}|' -i 51-sbig-debian.rules
     '';
@@ -516,7 +516,7 @@ in
       libnova
     ];
     postPatch = ''
-      substituteInPlace CMakeLists.txt --replace "/lib/udev/rules.d" "lib/udev/rules.d"
+      substituteInPlace CMakeLists.txt --replace-fail "/lib/udev/rules.d" "lib/udev/rules.d"
     '';
   };
 
@@ -637,11 +637,11 @@ in
 
     postPatch = ''
       substituteInPlace CMakeLists.txt \
-        --replace "/lib/udev/rules.d" "lib/udev/rules.d" \
-        --replace "/lib/firmware" "lib/firmware"
+        --replace-fail "/lib/udev/rules.d" "lib/udev/rules.d" \
+        --replace-fail "/lib/firmware" "lib/firmware"
       substituteInPlace 99-meadedsi.rules \
-        --replace "/sbin/fxload" "${fxload}/sbin/fxload" \
-        --replace "/lib/firmware" "$out/lib/firmware"
+        --replace-fail "/sbin/fxload" "${fxload}/sbin/fxload" \
+        --replace-fail "/lib/firmware" "$out/lib/firmware"
 
       sed -e 's|-D $env{DEVNAME}|-p $env{BUSNUM},$env{DEVNUM}|' -i 99-meadedsi.rules
     '';
@@ -725,6 +725,16 @@ in
     propagatedBuildInputs = [ libgphoto2 ];
   };
 
+  indi-gpio = buildIndi3rdParty {
+    pname = "indi-gpio";
+    buildInputs = [
+      indilib
+      libgpiod_1
+      libnova
+      zlib
+    ];
+  };
+
   indi-gpsd = buildIndi3rdParty {
     pname = "indi-gpsd";
     buildInputs = [
@@ -862,7 +872,7 @@ in
     ];
 
     postPatch = ''
-      substituteInPlace CMakeLists.txt --replace "/lib/udev/rules.d" "lib/udev/rules.d"
+      substituteInPlace CMakeLists.txt --replace-fail "/lib/udev/rules.d" "lib/udev/rules.d"
     '';
   };
 
@@ -918,7 +928,7 @@ in
     ];
 
     postPatch = ''
-      substituteInPlace CMakeLists.txt --replace "/lib/udev/rules.d" "lib/udev/rules.d"
+      substituteInPlace CMakeLists.txt --replace-fail "/lib/udev/rules.d" "lib/udev/rules.d"
     '';
 
     meta.platforms = libqsi.meta.platforms;
@@ -1015,7 +1025,7 @@ in
       libusb1
     ];
     postPatch = ''
-      substituteInPlace CMakeLists.txt --replace "/lib/udev/rules.d" "lib/udev/rules.d"
+      substituteInPlace CMakeLists.txt --replace-fail "/lib/udev/rules.d" "lib/udev/rules.d"
     '';
   };
 
