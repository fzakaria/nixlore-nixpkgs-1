From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sndio: 1.9.0 -> 1.10.0
Date: Tue, 06 Aug 2024 20:57:30 +0000
Message-ID: <332825.patch.1ed6ea679378@nixpkgs.nixlore.dev>
In-Reply-To: <332825@nixpkgs.nixlore.dev>
References: <332825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332825/commits/1ed6ea6793788f3b6dfa661926345922d93dc15d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/sndio/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/sndio/default.nix b/pkgs/misc/sndio/default.nix
index 2da49d1f45bc..40f308280e62 100644
--- a/pkgs/misc/sndio/default.nix
+++ b/pkgs/misc/sndio/default.nix
@@ -1,12 +1,12 @@
-{ lib, stdenv, fetchurl, alsa-lib, fixDarwinDylibNames }:
+{ lib, stdenv, fetchurl, alsa-lib, fixDarwinDylibNames, gitUpdater }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sndio";
-  version = "1.9.0";
+  version = "1.10.0";
 
   src = fetchurl {
     url = "https://www.sndio.org/sndio-${finalAttrs.version}.tar.gz";
-    hash = "sha256-8wgm/JwH42nTkk1fzt9qClPA30rh9atQ/pzygFQPaZo=";
+    hash = "sha256-vr07/QHFDJN2zz54FLk3m+2eF9A5O1ETt+t6PQ0DjFQ=";
   };
 
   nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
@@ -18,6 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   enableParallelBuilding = true;
+  # does not provide --disable-static
+  dontDisableStatic = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://sndio.org/git/sndio";
+    rev-prefix = "v";
+  };
 
   meta = {
     homepage = "https://www.sndio.org";
