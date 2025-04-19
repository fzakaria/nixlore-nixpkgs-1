From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jack2: Don't use special libs for NetJack
Date: Sat, 19 Apr 2025 08:47:15 +0000
Message-ID: <400004.patch.71837b51e71f@nixpkgs.nixlore.dev>
In-Reply-To: <400004@nixpkgs.nixlore.dev>
References: <400004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400004/commits/71837b51e71f7799f8a27902859dc7a18a0a0694
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NetJack is little used and basically unmaintained.
libopus [1] and celt [2] are only used for NetJack.

NetJack also supports an in-house implementation, which is sample-based.
This means dropping celt and opus should not actually affect any users.

[1] https://github.com/search?q=repo%3Ajackaudio%2Fjack2+opus+NOT+path%3Acommon%2FJackNet*&type=code
[2] https://github.com/search?q=repo%3Ajackaudio%2Fjack2+celt+NOT+path%3Acommon%2FJackNet*&type=code
---
 pkgs/misc/jackaudio/default.nix | 5 -----
 pkgs/top-level/all-packages.nix | 4 +---
 2 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
index 6098c9a5d419..774185941a9b 100644
--- a/pkgs/misc/jackaudio/default.nix
+++ b/pkgs/misc/jackaudio/default.nix
@@ -7,7 +7,6 @@
   python3Packages,
   makeWrapper,
   libsamplerate,
-  celt,
   wafHook,
   # Darwin Dependencies
   aften,
@@ -19,7 +18,6 @@
   dbus ? null,
   libffado ? null,
   alsa-lib ? null,
-  libopus ? null,
 
   # Extra options
   prefix ? "",
@@ -38,7 +36,6 @@ let
   optPythonDBus = if libOnly then null else shouldUsePkg dbus-python;
   optLibffado = if libOnly then null else shouldUsePkg libffado;
   optAlsaLib = if libOnly then null else shouldUsePkg alsa-lib;
-  optLibopus = shouldUsePkg libopus;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "${prefix}jack2";
@@ -64,12 +61,10 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     [
       libsamplerate
-      celt
       optDbus
       optPythonDBus
       optLibffado
       optAlsaLib
-      optLibopus
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       aften
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ffb27bcd75e..d9d1705a1ec8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15989,9 +15989,7 @@ with pkgs;
   # using the new configuration style proposal which is unstable
   jack1 = callPackage ../misc/jackaudio/jack1.nix { };
 
-  jack2 = callPackage ../misc/jackaudio {
-    libopus = libopus.override { withCustomModes = true; };
-  };
+  jack2 = callPackage ../misc/jackaudio { };
 
   libjack2 = jack2.override { prefix = "lib"; };
 
