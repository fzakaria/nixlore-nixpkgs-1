From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libscfg: format, add updateScript
Date: Tue, 01 Oct 2024 08:21:30 +0000
Message-ID: <345668.patch.f49c7fec76c6@nixpkgs.nixlore.dev>
In-Reply-To: <345668@nixpkgs.nixlore.dev>
References: <345668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345668/commits/f49c7fec76c6a0786f6d8136601f855744cc8d08
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libscfg/package.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libscfg/package.nix b/pkgs/by-name/li/libscfg/package.nix
index 333433d8c42c..adf08d291a73 100644
--- a/pkgs/by-name/li/libscfg/package.nix
+++ b/pkgs/by-name/li/libscfg/package.nix
@@ -1,4 +1,13 @@
-{ stdenv, lib, fetchFromSourcehut, meson, ninja, pkg-config, wayland }:
+{
+  stdenv,
+  lib,
+  fetchFromSourcehut,
+  meson,
+  ninja,
+  pkg-config,
+  wayland,
+  nix-update-script,
+}:
 
 stdenv.mkDerivation rec {
   pname = "libscfg";
@@ -11,9 +20,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-aTcvs7QuDOx17U/yP37LhvIGxmm2WR/6qFYRtfjRN6w=";
   };
 
-  nativeBuildInputs = [ meson ninja pkg-config ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
   buildInputs = [ wayland ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     homepage = "https://sr.ht/~emersion/libscfg";
     description = "Simple configuration file format";
