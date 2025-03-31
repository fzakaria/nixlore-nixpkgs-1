From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] portaudio: provide update script
Date: Mon, 31 Mar 2025 19:23:59 +0000
Message-ID: <394989.patch.360f3d978c5b@nixpkgs.nixlore.dev>
In-Reply-To: <394989@nixpkgs.nixlore.dev>
References: <394989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394989/commits/360f3d978c5bb47ac74b76efbdffaf88875da1be
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portaudio/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/portaudio/package.nix b/pkgs/by-name/po/portaudio/package.nix
index 97f572c8180e..717a723c142b 100644
--- a/pkgs/by-name/po/portaudio/package.nix
+++ b/pkgs/by-name/po/portaudio/package.nix
@@ -6,6 +6,7 @@
   libjack2,
   pkg-config,
   which,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -72,5 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     api_version = 19;
+    updateScript = nix-update-script { };
   };
 })
