From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] unifi-controller: patchelf unifi's sdnotify
Date: Sat, 04 Jan 2025 00:26:53 +0000
Message-ID: <370761.patch.0b6f4a29df29@nixpkgs.nixlore.dev>
In-Reply-To: <370761@nixpkgs.nixlore.dev>
References: <370761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370761/commits/0b6f4a29df29c083c41418f4809f14eea3fae9b7
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the following in server.log:

<launcher> ERROR sdnotify - failed to load ubnt_sdnotify_jni

java.lang.UnsatisfiedLinkError:
/var/lib/unifi/lib/native/Linux/x86_64/libubnt_sdnotify_jni.so:
libsystemd.so.0: cannot open shared object file: No such file or
directory
---
 pkgs/by-name/un/unifi/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/un/unifi/package.nix b/pkgs/by-name/un/unifi/package.nix
index 6af57d380923..85c1ee1d7192 100644
--- a/pkgs/by-name/un/unifi/package.nix
+++ b/pkgs/by-name/un/unifi/package.nix
@@ -4,6 +4,7 @@
   dpkg,
   fetchurl,
   nixosTests,
+  systemd,
 }:
 
 stdenv.mkDerivation rec {
@@ -28,6 +29,18 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  postInstall =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      ''
+        patchelf --add-needed "${systemd}/lib/libsystemd.so.0" "$out/lib/native/Linux/x86_64/libubnt_sdnotify_jni.so"
+      ''
+    else if stdenv.hostPlatform.system == "aarch64-linux" then
+      ''
+        patchelf --add-needed "${systemd}/lib/libsystemd.so.0" "$out/lib/native/Linux/aarch64/libubnt_sdnotify_jni.so"
+      ''
+    else
+      null;
+
   passthru.tests = {
     unifi = nixosTests.unifi;
   };
