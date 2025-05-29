From: "Shafa'el Zmeyev" <shafael170@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Add 'fakeroot' as dependency
Date: Thu, 29 May 2025 09:35:18 +0000
Message-ID: <412027.patch.3c663eefb53e@nixpkgs.nixlore.dev>
In-Reply-To: <412027@nixpkgs.nixlore.dev>
References: <412027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412027/commits/3c663eefb53ef214daf50e195c7c71e62ba54e79
X-GitHub-Login: Tenshou170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'fakeroot' is needed for installing extensions, or else it will return with an error.
---
 pkgs/by-name/wa/waydroid-helper/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
index 6f7e609321a3..4f6ca0793b18 100644
--- a/pkgs/by-name/wa/waydroid-helper/package.nix
+++ b/pkgs/by-name/wa/waydroid-helper/package.nix
@@ -16,6 +16,7 @@
   dbus,
   systemd,
   bash,
+  fakeroot,
   gobject-introspection,
 }:
 
@@ -54,6 +55,7 @@ python3Packages.buildPythonApplication rec {
     pkg-config
     wrapGAppsHook4
     desktop-file-utils
+    fakeroot
     gobject-introspection
   ];
 
