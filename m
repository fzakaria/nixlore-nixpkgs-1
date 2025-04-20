From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] SDL2_image_2_0: drop
Date: Sun, 20 Apr 2025 14:03:42 +0000
Message-ID: <400338.patch.837546493395@nixpkgs.nixlore.dev>
In-Reply-To: <400338@nixpkgs.nixlore.dev>
References: <400338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400338/commits/8375464933954bcf54e05f979a3d2aeca0bd2632
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_image_2_0/package.nix | 17 -----------------
 pkgs/top-level/aliases.nix                 |  1 +
 2 files changed, 1 insertion(+), 17 deletions(-)
 delete mode 100644 pkgs/by-name/sd/SDL2_image_2_0/package.nix

diff --git a/pkgs/by-name/sd/SDL2_image_2_0/package.nix b/pkgs/by-name/sd/SDL2_image_2_0/package.nix
deleted file mode 100644
index 4897ff5ad44a..000000000000
--- a/pkgs/by-name/sd/SDL2_image_2_0/package.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-# Dependency of pygame, toppler
-{ SDL2_image, fetchurl }:
-
-SDL2_image.overrideAttrs (oldAttrs: {
-  version = "2.0.5";
-  src = fetchurl {
-    inherit (oldAttrs.src) url;
-    hash = "sha256-vdX24CZoL31+G+C2BRsgnaL0AqLdi9HEvZwlrSYxCNA";
-  };
-
-  postPatch =
-    (oldAttrs.postPatch or "")
-    + ''
-      # allow newer autoreconf to run successfully
-      touch NEWS README AUTHORS ChangeLog
-    '';
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 566df1693f5f..92fa71c841f7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1569,6 +1569,7 @@ mapAliases {
   SDL_classic = SDL1; # Added 2024-09-03
   SDL1 = throw "'SDL1' has been removed as development ended long ago with SDL 2.0 replacing it, use SDL_compat instead"; # Added 2025-03-27
   SDL_gpu = throw "'SDL_gpu' has been removed due to lack of upstream maintenance and known users"; # Added 2025-03-15
+  SDL_image_2_0 = throw "'SDL_image_2_0' has been removed in favor of the latest version"; # Added 2025-04-20
   s2n = throw "'s2n' has been renamed to/replaced by 's2n-tls'"; # Converted to throw 2024-10-17
   sandboxfs = throw "'sandboxfs' has been removed due to being unmaintained, consider using linux namespaces for sandboxing instead"; # Added 2024-06-06
   sane-backends-git = throw "'sane-backends-git' has been renamed to/replaced by 'sane-backends'"; # Converted to throw 2024-10-17
