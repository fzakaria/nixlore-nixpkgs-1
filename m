From: "Emil Thorsoe" <jekarlson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/terminfo: ignore alacritty-graphics in all-terminfo test
Date: Sun, 13 Jul 2025 12:45:53 +0000
Message-ID: <424822.patch.cef2ac41b758@nixpkgs.nixlore.dev>
In-Reply-To: <424822@nixpkgs.nixlore.dev>
References: <424822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424822/commits/cef2ac41b75895494f06464b24651c436eac4412
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding alacritty-graphics terminfo would clobber alacritty terminfo.
---
 nixos/tests/all-terminfo.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/all-terminfo.nix b/nixos/tests/all-terminfo.nix
index dad52834cb8b..fce2b8a0dd5b 100644
--- a/nixos/tests/all-terminfo.nix
+++ b/nixos/tests/all-terminfo.nix
@@ -13,6 +13,10 @@
       ...
     }:
     let
+      # Use derivations instead of attr names to avoid listing missing packages
+      maskedTerminfos = with pkgs; [
+        alacritty-graphics # would clobber alacritty terminfo
+      ];
       infoFilter =
         name: drv:
         let
@@ -23,7 +27,8 @@
         && o.value ? outputs
         && builtins.elem "terminfo" o.value.outputs
         && !o.value.meta.broken
-        && lib.meta.availableOn pkgs.stdenv.hostPlatform o.value;
+        && lib.meta.availableOn pkgs.stdenv.hostPlatform o.value
+        && !(builtins.elem o.value maskedTerminfos);
       terminfos = lib.filterAttrs infoFilter pkgs;
       excludedTerminfos = lib.filterAttrs (
         _: drv: !(builtins.elem drv.terminfo config.environment.systemPackages)
