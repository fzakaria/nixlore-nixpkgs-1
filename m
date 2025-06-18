From: "Saterfield990" <traysaterfield@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentracker: unstable-2021-08-23 -> 1.0-unstable-2025-04-25
Date: Wed, 18 Jun 2025 10:43:46 +0000
Message-ID: <417801.patch.0c5664ad47e9@nixpkgs.nixlore.dev>
In-Reply-To: <417801@nixpkgs.nixlore.dev>
References: <417801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417801/commits/0c5664ad47e9dc086ab816c52407a32a656c8864
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentracker/package.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/op/opentracker/package.nix b/pkgs/by-name/op/opentracker/package.nix
index 06a138381228..d228846ddce8 100644
--- a/pkgs/by-name/op/opentracker/package.nix
+++ b/pkgs/by-name/op/opentracker/package.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation {
   pname = "opentracker";
-  version = "unstable-2021-08-23";
+  version = "1.0-unstable-2025-04-25";
 
   src = fetchgit {
     url = "https://erdgeist.org/gitweb/opentracker";
-    rev = "110868ec4ebe60521d5a4ced63feca6a1cf0aa2a";
-    sha256 = "sha256-SuElfmk7zONolTiyg0pyvbfvyJRn3r9OrXwpTzLw8LI=";
+    rev = "b20b0b89264e9d28ab873b8b1cc9ba73cdb58aeb";
+    hash = "sha256-wzmXQvum30svpdKVr8ei4+I7lF2NgGHCmlQwAtUPSiw=";
   };
 
   buildInputs = [
@@ -29,21 +29,21 @@ stdenv.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-    install -D opentracker $out/bin/opentracker
-    install -D opentracker.conf.sample $out/share/doc/opentracker.conf.sample
+
+    install -Dm755 opentracker -t $out/bin
+    install -Dm644 opentracker.conf.sample -t $out/share/doc
+
     runHook postInstall
   '';
 
-  passthru.tests = {
-    bittorrent-integration = nixosTests.bittorrent;
-  };
+  passthru.tests.bittorrent-integration = nixosTests.bittorrent;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://erdgeist.org/arts/software/opentracker/";
-    license = licenses.beerware;
-    platforms = platforms.linux;
+    license = lib.licenses.beerware;
+    platforms = lib.platforms.linux;
     description = "Bittorrent tracker project which aims for minimal resource usage and is intended to run at your wlan router";
     mainProgram = "opentracker";
-    maintainers = with maintainers; [ makefu ];
+    maintainers = with lib.maintainers; [ makefu ];
   };
 }
