From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] libcardiacarrest: refactor
Date: Fri, 04 Oct 2024 01:06:12 +0000
Message-ID: <346288.patch.17bb29c858b9@nixpkgs.nixlore.dev>
In-Reply-To: <346288@nixpkgs.nixlore.dev>
References: <346288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346288/commits/17bb29c858b90aca3a14b69d89fffb54f59d6831
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- parameterize src.rev
- strictDeps
- rewrite meta
---
 pkgs/by-name/li/libcardiacarrest/package.nix | 48 ++++++++++----------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/li/libcardiacarrest/package.nix b/pkgs/by-name/li/libcardiacarrest/package.nix
index 83b87ce3e2a0..121382abe64d 100644
--- a/pkgs/by-name/li/libcardiacarrest/package.nix
+++ b/pkgs/by-name/li/libcardiacarrest/package.nix
@@ -7,15 +7,15 @@
   stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libcardiacarrest";
   version = "12.2.8"; # <PA API version>.<version>
 
   src = fetchFromGitHub {
     owner = "oxij";
     repo = "libcardiacarrest";
-    rev = "d89639f5b2d298cf74af26880f5ebf50e645166d";
-    sha256 = "0vrigwcw3g8zknqyznv6y3437ahn1w00gv3d303smmygr0p8bd94";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-JLWFLsjP16oHGG3sBwAPFqozyPBm2++xnR+9wRl/MW8=";
   };
 
   outputs = [
@@ -29,30 +29,30 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "PREFIX=$(out)" ];
 
+  strictDeps = true;
+
   postInstall = ''
     moveToOutput $out/include $dev
     moveToOutput $out/lib/pkgconfig $dev
     moveToOutput $out/lib/cmake $dev
   '';
 
-  meta =
-    with lib;
-    src.meta
-    // {
-      description = "Trivial implementation of libpulse PulseAudio library API";
-      longDescription = ''
-        libcardiacarrest is a trivial implementation of libpulse
-        PulseAudio library API that unconditionally (but gracefully)
-        fails to connect to the PulseAudio daemon and does nothing else.
-
-        apulse and pressureaudio (which uses apulse internally) are an
-        inspiration for this but unlike those two projects
-        libcardiacarrest is not an emulation layer, all it does is it
-        gracefully fails to provide the requested PulseAudio service
-        hoping the application would try something else (e.g. ALSA or
-        JACK).
-      '';
-      license = libpulseaudio.meta.license; # "same as PA headers"
-      maintainers = [ maintainers.oxij ]; # also the author
-    };
-}
+  meta = {
+    homepage = "https://github.com/oxij/libcardiacarrest";
+    description = "Trivial implementation of libpulse PulseAudio library API";
+    longDescription = ''
+      libcardiacarrest is a trivial implementation of libpulse PulseAudio
+      library API that unconditionally (but gracefully) fails to connect to the
+      PulseAudio daemon and does nothing else.
+
+      apulse and pressureaudio (which uses apulse internally) are an inspiration
+      for this but unlike those two projects libcardiacarrest is not an
+      emulation layer, all it does is it gracefully fails to provide the
+      requested PulseAudio service hoping the application would try something
+      else (e.g. ALSA or JACK).
+    '';
+    changelog = "https://github.com/oxij/libcardiacarrest/releases/tag/v${finalAttrs.version}";
+    inherit (libpulseaudio.meta) license platforms; # "same as PA headers"
+    maintainers = with lib.maintainers; [ oxij ]; # also the author
+  };
+})
