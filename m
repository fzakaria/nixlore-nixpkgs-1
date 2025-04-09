From: "L-Trump" <ltrump@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xdg-desktop-portal-termfilechooser: add updateScript; add maintainer
Date: Wed, 09 Apr 2025 01:36:15 +0000
Message-ID: <397257.patch.d5b843c74e78@nixpkgs.nixlore.dev>
In-Reply-To: <397257@nixpkgs.nixlore.dev>
References: <397257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397257/commits/d5b843c74e7869d1c0e1dca9188795e64fb04444
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xd/xdg-desktop-portal-termfilechooser/package.nix     | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
index 007e93ff39a7..64220e3c483a 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
@@ -9,6 +9,7 @@
   inih,
   systemd,
   scdoc,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-desktop-portal-termfilechooser";
@@ -36,12 +37,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [ "-Dsd-bus-provider=libsystemd" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "xdg-desktop-portal backend for choosing files with your favorite file chooser";
     homepage = "https://github.com/hunkyburrito/xdg-desktop-portal-termfilechooser";
     license = licenses.mit;
     platforms = platforms.linux;
-    maintainers = with lib.maintainers; [ body20002 ];
+    maintainers = with lib.maintainers; [
+      body20002
+      ltrump
+    ];
     mainProgram = "xdg-desktop-portal-termfilechooser";
   };
 })
