From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] zenity.updateScript: Fix version policy
Date: Sat, 08 Feb 2025 22:00:28 +0000
Message-ID: <380474.patch.0e7841732545@nixpkgs.nixlore.dev>
In-Reply-To: <380474@nixpkgs.nixlore.dev>
References: <380474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380474/commits/0e7841732545cd0c2781090a6b702876025ee7fc
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zenity 4.1.90 is the first alpha release of Zenity for the 4.2 release cycle:
https://gitlab.gnome.org/GNOME/zenity/-/blob/4.1.90/NEWS
---
 pkgs/by-name/ze/zenity/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ze/zenity/package.nix b/pkgs/by-name/ze/zenity/package.nix
index e4c6f275e205..251838fede6e 100644
--- a/pkgs/by-name/ze/zenity/package.nix
+++ b/pkgs/by-name/ze/zenity/package.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "zenity";
+      versionPolicy = "odd-unstable";
     };
   };
 
