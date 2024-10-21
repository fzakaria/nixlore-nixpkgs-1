From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos/drivers: adapt better tmpfiles interface
Date: Mon, 21 Oct 2024 06:59:07 +0000
Message-ID: <350161.patch.489fe8925ef0@nixpkgs.nixlore.dev>
In-Reply-To: <350161@nixpkgs.nixlore.dev>
References: <350161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350161/commits/489fe8925ef0ebc722fad6b152d592e9a84d2a1f
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/drivers/default.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/hardware/drivers/default.nix b/nixos/modules/hardware/drivers/default.nix
index f777ee5c01b1..75108ba17963 100644
--- a/nixos/modules/hardware/drivers/default.nix
+++ b/nixos/modules/hardware/drivers/default.nix
@@ -67,16 +67,15 @@ in
       }
     ];
 
-    systemd.tmpfiles.rules = [
-      "L+ /run/opengl-driver - - - - ${envFor pkgs}"
-      (
-        if pkgs.stdenv.is32bit then
-          "L+ /run/opengl-driver-32 - - - - opengl-driver"
+    systemd.tmpfiles.settings.graphics-driver = {
+      "/run/opengl-driver"."L+".argument = toString (envFor pkgs);
+      "/run/opengl-driver-32" =
+        if pkgs.stdenv.hostPlatform.isi686 then
+          { "L+".argument = "opengl-driver"; }
         else if this.support32Bit then
-          "L+ /run/opengl-driver-32 - - - - ${envFor pkgs.pkgsi686Linux}"
+          { "L+".argument = toString (envFor pkgs.pkgsi686Linux); }
         else
-          "r /run/opengl-driver-32"
-      )
-    ];
+          { "r" = { }; };
+    };
   };
 }
