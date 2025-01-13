From: "normalc" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ruffle-bin: wip: rename to `withXorg`
Date: Mon, 13 Jan 2025 18:32:32 +0000
Message-ID: <373520.patch.4f1d2d402cbc@nixpkgs.nixlore.dev>
In-Reply-To: <373520@nixpkgs.nixlore.dev>
References: <373520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373520/commits/4f1d2d402cbc5b7fc3effc179e2f30cef8cfa7f5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruffle-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/ruffle-bin/package.nix b/pkgs/by-name/ru/ruffle-bin/package.nix
index acbda2e28863..febdf723b4d0 100644
--- a/pkgs/by-name/ru/ruffle-bin/package.nix
+++ b/pkgs/by-name/ru/ruffle-bin/package.nix
@@ -11,7 +11,7 @@
   vulkan-loader,
   xorg,
   openh264,
-  xorgSupport ? stdenvNoCC.hostPlatform.isLinux,
+  withXorg ? stdenvNoCC.hostPlatform.isLinux,
 }:
 let
   pname = "ruffle-bin";
@@ -59,7 +59,7 @@ let
         vulkan-loader
         openh264-2-4-1
       ]
-      ++ lib.optionals xorgSupport [
+      ++ lib.optionals withXorg [
         xorg.libX11
         xorg.libXcursor
         xorg.libXi
