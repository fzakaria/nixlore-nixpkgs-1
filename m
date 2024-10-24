From: "zi3m5f" <113244000+zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appimage-run: add xdg-user-dirs for flutter apps
Date: Thu, 24 Oct 2024 15:08:02 +0000
Message-ID: <350962.patch.375458eb1769@nixpkgs.nixlore.dev>
In-Reply-To: <350962@nixpkgs.nixlore.dev>
References: <350962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350962/commits/375458eb17697c4d332311f0af61e519675f0c92
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many flutter apps indirectly depend on `xdg-user-dir` being in PATH by using `path_provider` which in turn uses `xdg_directories`. See the flutter packages for more:

https://github.com/flutter/packages/blob/a87eddf0c281d5d017093125c1a8d9161257741f/packages/xdg_directories/lib/xdg_directories.dart#L188
---
 pkgs/build-support/appimage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 2faf818d24ea..935387f670f6 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -121,6 +121,7 @@ rec {
         xorg.xrandr
         which
         perl
+        xdg-user-dirs # flutter desktop apps
         xdg-utils
         iana-etc
         krb5
