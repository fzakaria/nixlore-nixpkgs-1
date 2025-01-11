From: "Olivier 'reivilibre" <git.contact@librepush.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] picoprobe-udev-rules: remove as it is subsumed by probe-rs-udev-rules
Date: Sat, 11 Jan 2025 19:19:01 +0000
Message-ID: <373008.patch.de648fe0a5e7@nixpkgs.nixlore.dev>
In-Reply-To: <373008@nixpkgs.nixlore.dev>
References: <373008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373008/commits/de648fe0a5e7624d5b48f6de1ba7888dd27edf63
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Olivier 'reivilibre <git.contact@librepush.net>
---
 .../pi/picoprobe-udev-rules/package.nix       | 36 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/pi/picoprobe-udev-rules/package.nix

diff --git a/pkgs/by-name/pi/picoprobe-udev-rules/package.nix b/pkgs/by-name/pi/picoprobe-udev-rules/package.nix
deleted file mode 100644
index 4f4c16a5fd1f..000000000000
--- a/pkgs/by-name/pi/picoprobe-udev-rules/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-## Usage
-# In NixOS, simply add this package to services.udev.packages:
-#   services.udev.packages = [ pkgs.picoprobe-udev-rules ];
-
-stdenv.mkDerivation rec {
-  pname = "picoprobe-udev-rules";
-  version = "unstable-2023-01-31";
-
-  src = fetchurl {
-    url = "https://raw.githubusercontent.com/probe-rs/webpage/1cba61acc6ecb5ff96f74641269844ad88ad8ad5/static/files/69-probe-rs.rules";
-    sha256 = "sha256-vQMPX3Amttja0u03KWGnPDAVTGM9ekJ+IBTjW+xlJS0=";
-  };
-
-  dontUnpack = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -D $src $out/lib/udev/rules.d/69-probe-rs.rules
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://probe.rs/docs/getting-started/probe-setup/#udev-rules";
-    description = "Picoprobe udev rules list";
-    platforms = platforms.linux;
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ mglolenstine ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 26d96c09662b..8236152bee28 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1049,6 +1049,7 @@ mapAliases {
   pgadmin = pgadmin4;
   pharo-spur64 = pharo; # Added 2022-08-03
   picom-next = picom; # Added 2024-02-13
+  picoprobe-udev-rules = lib.warn "'picoprobe-udev-rules' has been renamed to 'probe-rs-udev-rules' to reflect that it includes all probe-rs-supported devices." probe-rs-udev-rules; # Added 2025-01-11
   pict-rs_0_3 = throw "pict-rs_0_3 has been removed, as it was an outdated version and no longer compiled"; # Added 2024-08-20
 
   pipewire_0_2 = throw "pipewire_0_2 has been removed as it is outdated and no longer used"; # Added 2024-07-28
