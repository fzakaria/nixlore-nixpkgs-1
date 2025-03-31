From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] portaudio: check pkg-config modules
Date: Mon, 31 Mar 2025 19:24:03 +0000
Message-ID: <394989.patch.fe7a2ce5aecb@nixpkgs.nixlore.dev>
In-Reply-To: <394989@nixpkgs.nixlore.dev>
References: <394989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394989/commits/fe7a2ce5aecb1d9ab504ae71acb6b98980f99bca
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portaudio/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/po/portaudio/package.nix b/pkgs/by-name/po/portaudio/package.nix
index 211cbfab39ff..fcaee18098dc 100644
--- a/pkgs/by-name/po/portaudio/package.nix
+++ b/pkgs/by-name/po/portaudio/package.nix
@@ -7,6 +7,7 @@
   libjack2,
   pkg-config,
   which,
+  testers,
   nix-update-script,
 }:
 
@@ -64,10 +65,13 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ ];
     platforms = lib.platforms.unix;
+
+    pkgConfigModules = [ "portaudio-2.0" ];
   };
 
   passthru = {
     api_version = 19;
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     updateScript = nix-update-script {
       extraArgs = [ "--version=branch" ];
     };
