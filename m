From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/qt: Do not require qt.style to be set with qt.platformTheme=gnome
Date: Tue, 30 Jan 2024 15:29:16 +0000
Message-ID: <285018.patch.c6a6bbc629df@nixpkgs.nixlore.dev>
In-Reply-To: <285018@nixpkgs.nixlore.dev>
References: <285018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285018/commits/c6a6bbc629df152b7ba24c64f763ccb9b61a7fde
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With qgnomeplatform 0.9.0 and later, dynamic switching of the GNOME
theme is performed by default.
---
 nixos/modules/config/qt.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/qt.nix b/nixos/modules/config/qt.nix
index d78d4f092b72..3973399cf56b 100644
--- a/nixos/modules/config/qt.nix
+++ b/nixos/modules/config/qt.nix
@@ -227,9 +227,9 @@ in
       in
       [
         {
-          assertion = cfg.platformTheme == "gnome" -> (builtins.elem cfg.style gnomeStyles);
+          assertion = (cfg.platformTheme == "gnome" && cfg.style != null) -> (builtins.elem cfg.style gnomeStyles);
           message = ''
-            `qt.platformTheme` "gnome" must have `qt.style` set to a theme that supports both Qt and Gtk,
+            `qt.platformTheme` "gnome" must be unset or have `qt.style` set to a theme that supports both Qt and Gtk,
             for example: ${lib.concatStringsSep ", " gnomeStyles}.
           '';
         }
