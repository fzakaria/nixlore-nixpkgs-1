From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installation-device: use a bigger hammer
Date: Tue, 03 Sep 2024 07:52:44 +0000
Message-ID: <339199.patch.878922a902c7@nixpkgs.nixlore.dev>
In-Reply-To: <339199@nixpkgs.nixlore.dev>
References: <339199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339199/commits/878922a902c79fccf7bb606e18a1dc54eb1dcb61
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Untrimmed mbrola-voices is leaking into the installer images again.
Instead of trying to manually squash every path it could possibly
leak through, use a very big hammer.
---
 nixos/modules/profiles/installation-device.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index 7e5aec053df9..7e22d4b6b684 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -128,13 +128,13 @@ with lib;
     nix.settings.trusted-users = [ "nixos" ];
 
     # Install less voices for speechd to save some space
-    services.speechd.package = pkgs.speechd.override {
-      mbrola = pkgs.mbrola.override {
-        mbrola-voices = pkgs.mbrola-voices.override {
+    nixpkgs.overlays = [
+      (_: prev: {
+        mbrola-voices = prev.mbrola-voices.override {
           # only ship with one voice per language
           languages = [ "*1" ];
         };
-      };
-    };
+      })
+    ];
   };
 }
