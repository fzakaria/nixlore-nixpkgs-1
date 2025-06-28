From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rutabaga_gfx: tighten platforms
Date: Sat, 28 Jun 2025 09:29:11 +0000
Message-ID: <420726.patch.bf574491ee27@nixpkgs.nixlore.dev>
In-Reply-To: <420726@nixpkgs.nixlore.dev>
References: <420726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420726/commits/bf574491ee277d1d02559d9c89655c03665b54e8
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's use the actual list of supported platforms, rather than adding
to badPlatforms one at a time as we run into platforms that don't
work.
---
 pkgs/by-name/ru/rutabaga_gfx/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rutabaga_gfx/package.nix b/pkgs/by-name/ru/rutabaga_gfx/package.nix
index efaec27ec715..431b60f173f9 100644
--- a/pkgs/by-name/ru/rutabaga_gfx/package.nix
+++ b/pkgs/by-name/ru/rutabaga_gfx/package.nix
@@ -92,8 +92,16 @@ stdenv.mkDerivation (finalAttrs: {
     description = "cross-platform abstraction for GPU and display virtualization";
     license = licenses.bsd3;
     maintainers = with maintainers; [ qyliss ];
-    platforms = platforms.darwin ++ platforms.linux;
-    # error[E0432]: unresolved import `self::consts`
-    badPlatforms = [ "loongarch64-linux" ];
+    platforms = [
+      # src/generated/virgl_debug_callback_bindings.rs
+      "aarch64-darwin"
+      "aarch64-linux"
+      "armv5tel-linux"
+      "armv6l-linux"
+      "armv7a-linux"
+      "armv7l-linux"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
   };
 })
