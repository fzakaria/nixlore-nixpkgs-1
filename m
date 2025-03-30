From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkit: fix build
Date: Sun, 30 Mar 2025 17:04:05 +0000
Message-ID: <394675.patch.0d52ef64bd43@nixpkgs.nixlore.dev>
In-Reply-To: <394675@nixpkgs.nixlore.dev>
References: <394675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394675/commits/0d52ef64bd43e21b795654b9b5b01177a3de3644
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix for building without systemd ended up breaking the build with
systemd.  Give them the same behaviour as much as possible to try to
avoid one breaking without the other.

Fixes: 12f68bf1179f ("polkit: fix building with useSystemd = false")
---
 pkgs/by-name/po/polkit/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/po/polkit/package.nix b/pkgs/by-name/po/polkit/package.nix
index fdd957b47b9f..dff06f9e1e9c 100644
--- a/pkgs/by-name/po/polkit/package.nix
+++ b/pkgs/by-name/po/polkit/package.nix
@@ -135,6 +135,11 @@ stdenv.mkDerivation rec {
     # so we need to convince it to install all files to a temporary
     # location using DESTDIR and then move it to proper one in postInstall.
     DESTDIR = "dest";
+
+    # Set these to the default locations, so the builds with and
+    # without systemd can have the same installation path below.
+    PKG_CONFIG_SYSTEMD_SYSUSERS_DIR = "/usr/lib/sysusers.d";
+    PKG_CONFIG_SYSTEMD_TMPFILES_DIR = "/usr/lib/tmpfiles.d";
   };
 
   mesonFlags =
