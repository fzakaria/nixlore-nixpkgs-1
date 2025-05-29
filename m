From: "David ADLER" <david.adler@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fix: argyllcms rules
Date: Thu, 29 May 2025 05:15:49 +0000
Message-ID: <411965.patch.c5eadc75a3bb@nixpkgs.nixlore.dev>
In-Reply-To: <411965@nixpkgs.nixlore.dev>
References: <411965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411965/commits/c5eadc75a3bb9e0d20dbe4cc1e969cb31c9c064e
X-GitHub-Login: adavida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argyllcms/package.nix |  2 +-
 pkgs/by-name/ar/argyllcms/udev.patch  | 10 ++++++++++
 2 files changed, 11 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ar/argyllcms/udev.patch

diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
index f43067627022..fa2514eef69d 100644
--- a/pkgs/by-name/ar/argyllcms/package.nix
+++ b/pkgs/by-name/ar/argyllcms/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     replaceVars ./jam-cross.patch {
       emulator = stdenv.hostPlatform.emulator buildPackages;
     }
-  );
+  ) ++ [ ./udev.patch ];
 
   postPatch = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
     substituteInPlace Jambase \
diff --git a/pkgs/by-name/ar/argyllcms/udev.patch b/pkgs/by-name/ar/argyllcms/udev.patch
new file mode 100644
index 000000000000..c5d0617a1ad7
--- /dev/null
+++ b/pkgs/by-name/ar/argyllcms/udev.patch
@@ -0,0 +1,10 @@
+--- a/usb/55-Argyll.rules
++++ b/usb/55-Argyll.rules
+@@ -143,8 +143,6 @@
+ 
+ # Set ID_VENDOR and ID_MODEL acording to VID and PID
+ # usb_id and/or usb-db might be needed on older systems
+-#ENV{COLORD_SENSOR_KIND}=="*?", ENV{ID_MODEL}=="", IMPORT{program}="usb_id --export %p"
+-#ENV{COLORD_SENSOR_KIND}=="*?", TEST=="/lib/udev/usb-db", ENV{ID_MODEL_FROM_DATABASE}=="", IMPORT{program}="usb-db %p"
+ ENV{COLORD_SENSOR_KIND}=="*?", ENV{ID_MODEL}=="", IMPORT{builtin}="usb_id"
+ ENV{COLORD_SENSOR_KIND}=="*?", ENV{ID_MODEL_FROM_DATABASE}=="", IMPORT{builtin}="hwdb --subsystem=usb"
