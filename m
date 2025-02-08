From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex-desktop: fix noBrokenSymlinks
Date: Sat, 08 Feb 2025 23:54:29 +0000
Message-ID: <380494.patch.76e87ff2198e@nixpkgs.nixlore.dev>
In-Reply-To: <380494@nixpkgs.nixlore.dev>
References: <380494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380494/commits/76e87ff2198e012a31e439f83863c98b7d5c3208
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plex-desktop/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index 49231cee5ac2..60f7a6c5bf51 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -119,6 +119,11 @@ let
       rm $out/usr/lib/x86_64-linux-gnu/libasound.so.2.0.0
       ln -s ${alsa-lib}/lib/libasound.so.2.0.0 $out/usr/lib/x86_64-linux-gnu/libasound.so.2.0.0
 
+      ln -snf ${glib.dev}/bin/gio-querymodules $out/usr/bin/gio-querymodules
+      ln -snf ${glib.dev}/bin/glib-compile-schemas $out/usr/bin/glib-compile-schemas
+      rm $out/usr/share/doc/libglib2.0-bin/changelog.Debian.gz
+      rm $out/usr/share/doc/libxml2/NEWS.gz
+
       runHook postInstall
     '';
   };
