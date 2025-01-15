From: "Chandler Swift" <chandler@chandlerswift.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owntracks-recorder: Install htdocs, not just binaries
Date: Wed, 15 Jan 2025 05:06:27 +0000
Message-ID: <373934.patch.7ebad821473c@nixpkgs.nixlore.dev>
In-Reply-To: <373934@nixpkgs.nixlore.dev>
References: <373934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373934/commits/7ebad821473c78c7cfdf17ecf9f9be91d2455d81
X-GitHub-Login: ChandlerSwift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ot-recorder binary expects to have the htdocs available to serve if
the web frontend is active, so those are added here, and the binary is
configured to point to the correct location by default. (The docroot can
still be overridden, e.g. to use https://github.com/owntracks/frontend,
with the `--doc-root` flag at runtime.)
---
 pkgs/by-name/ow/owntracks-recorder/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ow/owntracks-recorder/package.nix b/pkgs/by-name/ow/owntracks-recorder/package.nix
index d164ac388aa5..7f11113a5a2c 100644
--- a/pkgs/by-name/ow/owntracks-recorder/package.nix
+++ b/pkgs/by-name/ow/owntracks-recorder/package.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace config.mk \
       --replace "INSTALLDIR = /usr/local" "INSTALLDIR = $out" \
+      --replace "DOCROOT = /var/spool/owntracks/recorder/htdocs" "DOCROOT = $out/htdocs" \
       --replace "WITH_LUA ?= no" "WITH_LUA ?= yes" \
       --replace "WITH_ENCRYPT ?= no" "WITH_ENCRYPT ?= yes"
 
@@ -62,6 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
     install -m 0755 ot-recorder $out/bin
     install -m 0755 ocat $out/bin
 
+    cp -r docroot $out/htdocs
+
     runHook postInstall
   '';
 
