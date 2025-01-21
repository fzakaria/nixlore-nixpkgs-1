From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] gnomeExtensions.pano: Switch to libgda6
Date: Tue, 21 Jan 2025 00:57:59 +0000
Message-ID: <375415.patch.51b243109172@nixpkgs.nixlore.dev>
In-Reply-To: <375415@nixpkgs.nixlore.dev>
References: <375415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375415/commits/51b2431091720b4da36ef8534df5a39e37ba8b94
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgda5 is dead and pano supported both versions for a while:
https://github.com/oae/gnome-shell-pano/commit/9c8d23277a04108a7b334034e09073ac7d80ced9
---
 pkgs/desktops/gnome/extensions/extensionOverrides.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index 530470a4824d..8275885597e0 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -8,7 +8,7 @@
 , gobject-introspection
 , gsound
 , hddtemp
-, libgda
+, libgda6
 , libgtop
 , libhandy
 , liquidctl
@@ -119,7 +119,7 @@ super: lib.trivial.pipe super [
     };
     preInstall = ''
       substituteInPlace extension.js \
-        --replace-fail "import Gda from 'gi://Gda?version>=5.0'" "imports.gi.GIRepository.Repository.prepend_search_path('${libgda}/lib/girepository-1.0'); const Gda = (await import('gi://Gda')).default" \
+        --replace-fail "import Gda from 'gi://Gda?version>=5.0'" "imports.gi.GIRepository.Repository.prepend_search_path('${libgda6}/lib/girepository-1.0'); const Gda = (await import('gi://Gda')).default" \
         --replace-fail "import GSound from 'gi://GSound'" "imports.gi.GIRepository.Repository.prepend_search_path('${gsound}/lib/girepository-1.0'); const GSound = (await import('gi://GSound')).default"
     '';
   }))
