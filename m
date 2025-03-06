From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackaudio: fix cross build for FreeBSD
Date: Thu, 06 Mar 2025 19:34:37 +0000
Message-ID: <387699.patch.d2b4fdeef2ab@nixpkgs.nixlore.dev>
In-Reply-To: <387699@nixpkgs.nixlore.dev>
References: <387699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387699/commits/d2b4fdeef2abd2cb56b14e93002c3ff36cd35536
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/jackaudio/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
index ea9700f1c303..78e32544b1a3 100644
--- a/pkgs/misc/jackaudio/default.nix
+++ b/pkgs/misc/jackaudio/default.nix
@@ -19,6 +19,9 @@
   libobjc,
   Accelerate,
 
+  # BSD Dependencies
+  freebsd,
+
   # Optional Dependencies
   dbus ? null,
   libffado ? null,
@@ -84,6 +87,9 @@ stdenv.mkDerivation (finalAttrs: {
       CoreAudio
       Accelerate
       libobjc
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+      freebsd.libsysinfo
     ];
 
   patches = [
@@ -106,7 +112,10 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optional (optDbus != null) "--dbus"
     ++ lib.optional (optLibffado != null) "--firewire"
-    ++ lib.optional (optAlsaLib != null) "--alsa";
+    ++ lib.optional (optAlsaLib != null) "--alsa"
+    ++ lib.optional (
+      stdenv.hostPlatform != stdenv.buildPlatform
+    ) "--platform=${stdenv.hostPlatform.parsed.kernel.name}";
 
   postInstall = (
     if libOnly then
