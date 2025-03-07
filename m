From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] apcupsd: darwin support
Date: Fri, 07 Mar 2025 21:23:35 +0000
Message-ID: <388046.patch.6d3a4f57164d@nixpkgs.nixlore.dev>
In-Reply-To: <388046@nixpkgs.nixlore.dev>
References: <388046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388046/commits/6d3a4f57164d78f02bf2efa170ebdade440b29d9
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/by-name/ap/apcupsd/package.nix | 37 +++++++++++++++++++++++------
 1 file changed, 30 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ap/apcupsd/package.nix b/pkgs/by-name/ap/apcupsd/package.nix
index 6f9a57072da8..2c04890a04b3 100644
--- a/pkgs/by-name/ap/apcupsd/package.nix
+++ b/pkgs/by-name/ap/apcupsd/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   systemd,
   unixtools,
+  libusb-compat-0_1,
   coreutils,
   wall,
   hostname,
@@ -30,12 +31,27 @@ stdenv.mkDerivation rec {
     man
     unixtools.col
   ];
-  buildInputs = lib.optional enableCgiScripts gd;
 
-  prePatch = ''
-    sed -e "s,\$(INSTALL_PROGRAM) \$(STRIP),\$(INSTALL_PROGRAM)," \
-        -i ./src/apcagent/Makefile ./autoconf/targets.mak
-  '';
+  buildInputs =
+    lib.optional enableCgiScripts gd
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      libusb-compat-0_1
+    ];
+
+  prePatch =
+    ''
+      sed -e "s,\$(INSTALL_PROGRAM) \$(STRIP),\$(INSTALL_PROGRAM)," \
+          -i ./src/apcagent/Makefile ./autoconf/targets.mak
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace src/apcagent/Makefile \
+        --replace-fail "Applications" "$out/Applications"
+      substituteInPlace include/libusb.h.in \
+        --replace-fail "@LIBUSBH@" "${libusb-compat-0_1.dev}/include/usb.h"
+      substituteInPlace platforms/darwin/Makefile \
+        --replace-fail "/Library/LaunchDaemons" "$out/Library/LaunchDaemons" \
+        --replace-fail "/System/Library/Extensions" "$out/System/Library/Extensions"
+    '';
 
   preConfigure = ''
     sed -i 's|/bin/cat|${coreutils}/bin/cat|' configure
@@ -57,9 +73,15 @@ stdenv.mkDerivation rec {
       "--with-lock-dir=/run/lock"
       "--with-pid-dir=/run"
       "--enable-usb"
-      "ac_cv_path_SHUTDOWN=${systemd}/sbin/shutdown"
       "ac_cv_path_WALL=${wall}/bin/wall"
     ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      "ac_cv_path_SHUTDOWN=${systemd}/sbin/shutdown"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "ac_cv_path_SHUTDOWN=/sbin/shutdown"
+      "ac_cv_func_which_gethostbyname_r=no"
+    ]
     ++ lib.optionals enableCgiScripts [
       "--enable-cgi"
       "--with-cgi-bin=${placeholder "out"}/libexec/cgi-bin"
@@ -73,6 +95,7 @@ stdenv.mkDerivation rec {
                -e 's|^HOSTNAME=.*|HOSTNAME=`${hostname}/bin/hostname`|g' \
                "$file"
     done
+    rm -f "$out/bin/apcupsd-uninstall"
   '';
 
   passthru.tests.smoke = nixosTests.apcupsd;
@@ -81,7 +104,7 @@ stdenv.mkDerivation rec {
     description = "Daemon for controlling APC UPSes";
     homepage = "http://www.apcupsd.com/";
     license = licenses.gpl2Only;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = [ maintainers.bjornfor ];
   };
 }
