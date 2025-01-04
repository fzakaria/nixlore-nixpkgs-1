From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alsa-utils: replace /usr/bin in udev rules
Date: Sat, 04 Jan 2025 20:22:47 +0000
Message-ID: <370961.patch.f9fa7ef3e0be@nixpkgs.nixlore.dev>
In-Reply-To: <370961@nixpkgs.nixlore.dev>
References: <370961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370961/commits/f9fa7ef3e0be3e44c7d512fee5671df126f70031
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-utils/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/al/alsa-utils/package.nix b/pkgs/by-name/al/alsa-utils/package.nix
index f85f379380de..5865ccbee365 100644
--- a/pkgs/by-name/al/alsa-utils/package.nix
+++ b/pkgs/by-name/al/alsa-utils/package.nix
@@ -16,6 +16,7 @@
   pipewire,
   withPipewireLib ? true,
   symlinkJoin,
+  coreutils,
 }:
 
 let
@@ -65,6 +66,9 @@ stdenv.mkDerivation rec {
       ]
     }"
     wrapProgram $out/bin/aplay --set-default ALSA_PLUGIN_DIR ${plugin-dir}
+
+    sed -i $out/lib/udev/rules.d/*.rules \
+      -e 's,/usr/bin/cat,${coreutils}/bin/cat,g'
   '';
 
   passthru.updateScript = directoryListingUpdater {
