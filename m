From: "aktaboot" <akhtaboot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma: add qtbase by default
Date: Sat, 07 Sep 2024 20:59:42 +0000
Message-ID: <340381.patch.5e9766614150@nixpkgs.nixlore.dev>
In-Reply-To: <340381@nixpkgs.nixlore.dev>
References: <340381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340381/commits/5e9766614150743fd098d1fbc5fe8e694c992de9
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xdg-mime now calls qtpaths which is available in the qtbase package, see:
https://gitlab.freedesktop.org/xdg/xdg-utils/-/merge_requests/92/diffs
---
 nixos/modules/services/desktop-managers/plasma6.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index c165c0b47eed..bf9725f64d82 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -62,6 +62,7 @@ in {
       requiredPackages = [
         qtwayland # Hack? To make everything run on Wayland
         qtsvg # Needed to render SVG icons
+        qtbase # Needed by xdg-mime
 
         # Frameworks with globally loadable bits
         frameworkintegration # provides Qt plugin
