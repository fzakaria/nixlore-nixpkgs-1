From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate.mate-applets: Add missing mate-desktop
Date: Wed, 06 Dec 2023 13:40:46 +0000
Message-ID: <272478.patch.00dc7e4dd21b@nixpkgs.nixlore.dev>
In-Reply-To: <272478@nixpkgs.nixlore.dev>
References: <272478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272478/commits/00dc7e4dd21b6598aa4f599d6c8805cb335bde11
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we do `g_settings_new ("org.mate.lockdown")`, we will
need to pass this to the wrapper.

Fixes https://github.com/NixOS/nixpkgs/issues/271315.

(cherry picked from commit 105b66ba4892520f6a7ea6e2910f46c79cdc2b77)
---
 pkgs/desktops/mate/mate-applets/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/mate/mate-applets/default.nix b/pkgs/desktops/mate/mate-applets/default.nix
index 764f86cf061e..dfb4e4620c51 100644
--- a/pkgs/desktops/mate/mate-applets/default.nix
+++ b/pkgs/desktops/mate/mate-applets/default.nix
@@ -15,6 +15,7 @@
 , libgtop
 , libxml2
 , libnotify
+, mate-desktop
 , mate-panel
 , polkit
 , upower
@@ -53,6 +54,7 @@ stdenv.mkDerivation rec {
     libnotify
     libwnck
     libxml2
+    mate-desktop # for org.mate.lockdown
     mate-panel
     polkit
     upower
