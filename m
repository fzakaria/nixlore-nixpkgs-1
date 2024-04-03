From: "Nathan Ringo" <nathan@remexre.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] Remove the now-unused JVM.
Date: Wed, 03 Apr 2024 18:30:19 +0000
Message-ID: <301317.patch.2c6070f260a1@nixpkgs.nixlore.dev>
In-Reply-To: <301317@nixpkgs.nixlore.dev>
References: <301317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301317/commits/2c6070f260a15b9813f4b5df61270695651fee29
X-GitHub-Login: nyadiia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/mplab-x/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/mplab-x/default.nix b/pkgs/applications/editors/mplab-x/default.nix
index ffe769d69a72..d78d8ac3df6d 100644
--- a/pkgs/applications/editors/mplab-x/default.nix
+++ b/pkgs/applications/editors/mplab-x/default.nix
@@ -49,6 +49,8 @@ in stdenvNoCC.mkDerivation rec {
       --setenv HOME /tmp/home \
       -- /bin/fakeroot /installer --mode unattended
 
+    rm -r chroot/opt/microchip/mplabx/v6.20/sys
+
     runHook postBuild
   '';
   installPhase = ''
