From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] paho-mqtt-c: modernize
Date: Wed, 08 Jan 2025 01:54:57 +0000
Message-ID: <371999.patch.f83cf62e2330@nixpkgs.nixlore.dev>
In-Reply-To: <371999@nixpkgs.nixlore.dev>
References: <371999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371999/commits/f83cf62e2330d239592e8d36513d630b2d4c0c52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paho-mqtt-c/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pa/paho-mqtt-c/package.nix b/pkgs/by-name/pa/paho-mqtt-c/package.nix
index c9eb8c18ce57..bdf80407b19a 100644
--- a/pkgs/by-name/pa/paho-mqtt-c/package.nix
+++ b/pkgs/by-name/pa/paho-mqtt-c/package.nix
@@ -8,21 +8,21 @@
   enableShared ? !stdenv.hostPlatform.isStatic,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "paho.mqtt.c";
   version = "1.3.14";
 
   src = fetchFromGitHub {
     owner = "eclipse";
     repo = "paho.mqtt.c";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-42P55qzt3FUp6yQdsP82va0wXg0EWDRGL/KuZpjp04g=";
   };
 
   postPatch = ''
     substituteInPlace src/MQTTVersion.c \
-      --replace "namebuf[60]" "namebuf[120]" \
-      --replace "lib%s" "$out/lib/lib%s"
+      --replace-warn "namebuf[60]" "namebuf[120]" \
+      --replace-warn "lib%s" "$out/lib/lib%s"
   '';
 
   nativeBuildInputs = [ cmake ];
@@ -35,12 +35,12 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "PAHO_BUILD_SHARED" enableShared)
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Eclipse Paho MQTT C Client Library";
     mainProgram = "MQTTVersion";
     homepage = "https://www.eclipse.org/paho/";
-    license = licenses.epl20;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.unix;
+    license = lib.licenses.epl20;
+    maintainers = with lib.maintainers; [ sikmir ];
+    platforms = lib.platforms.unix;
   };
-}
+})
