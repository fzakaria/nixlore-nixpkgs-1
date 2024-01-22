From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailspring: fix mailspring not being able to find libGL
Date: Mon, 22 Jan 2024 01:30:06 +0000
Message-ID: <282748.patch.d1bfdd1f3fe8@nixpkgs.nixlore.dev>
In-Reply-To: <282748@nixpkgs.nixlore.dev>
References: <282748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282748/commits/d1bfdd1f3fe8fa27a9eacc3c6fbe64c39d87c6db
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/mailspring/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/mailspring/default.nix b/pkgs/applications/networking/mailreaders/mailspring/default.nix
index a211650d3d9a..94d7c291ebe5 100644
--- a/pkgs/applications/networking/mailreaders/mailspring/default.nix
+++ b/pkgs/applications/networking/mailreaders/mailspring/default.nix
@@ -16,6 +16,8 @@
 , udev
 , xorg
 , mesa
+, patchelf
+, libGL
 , libdrm
 , libappindicator
 }:
@@ -33,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoPatchelfHook
     dpkg
     wrapGAppsHook
+    patchelf
   ];
 
   buildInputs = [
@@ -58,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.getLib udev)
     libappindicator
     libsecret
+    libGL
   ];
 
   unpackPhase = ''
@@ -86,6 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
   postFixup = /* sh */ ''
     substituteInPlace $out/share/applications/Mailspring.desktop \
       --replace Exec=mailspring Exec=$out/bin/mailspring
+    patchelf --add-needed libGL.so.1 $out/share/mailspring/libEGL.so
   '';
 
   meta = {
