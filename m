From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lm_sensors: support reading config from /etc/sensors.d
Date: Tue, 10 Jun 2025 10:47:33 +0000
Message-ID: <415544.patch.d5b8048948c2@nixpkgs.nixlore.dev>
In-Reply-To: <415544@nixpkgs.nixlore.dev>
References: <415544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415544/commits/d5b8048948c256ca89075ea81115872f5487f57e
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lm_sensors/package.nix | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/lm/lm_sensors/package.nix b/pkgs/by-name/lm/lm_sensors/package.nix
index 9fcabb816a74..729419116d66 100644
--- a/pkgs/by-name/lm/lm_sensors/package.nix
+++ b/pkgs/by-name/lm/lm_sensors/package.nix
@@ -15,8 +15,8 @@
 let
   version = "3.6.0";
   tag = "V" + lib.replaceStrings [ "." ] [ "-" ] version;
-in
 
+in
 stdenv.mkDerivation {
   pname = "lm-sensors";
   inherit version;
@@ -45,13 +45,20 @@ stdenv.mkDerivation {
     "doc"
   ];
 
-  # Upstream build system have knob to enable and disable building of static
-  # library, shared library is built unconditionally.
-  postPatch = lib.optionalString stdenv.hostPlatform.isStatic ''
-    sed -i 'lib/Module.mk' -e '/LIBTARGETS :=/,+1d; /-m 755/ d'
-    substituteInPlace prog/sensors/Module.mk \
-      --replace-fail 'lib/$(LIBSHBASENAME)' ""
-  '';
+  postPatch =
+    # This allows sensors to continue reading the sensors3.conf as provided by
+    # upstream and also look for config fragments in /etc/sensors.d
+    ''
+      substituteInPlace lib/init.c \
+        --replace-fail 'ETCDIR "/sensors.d"' '"/etc/sensors.d"'
+    ''
+    # Upstream build system have knob to enable and disable building of static
+    # library, shared library is built unconditionally.
+    + lib.optionalString stdenv.hostPlatform.isStatic ''
+      sed -i 'lib/Module.mk' -e '/LIBTARGETS :=/,+1d; /-m 755/ d'
+      substituteInPlace prog/sensors/Module.mk \
+        --replace-fail 'lib/$(LIBSHBASENAME)' ""
+    '';
 
   nativeBuildInputs = [
     bison
