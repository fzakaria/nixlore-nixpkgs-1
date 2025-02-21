From: "Rua" <ruawhitepaw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Add missing `mkOption`
Date: Fri, 21 Feb 2025 15:30:00 +0000
Message-ID: <383973.patch.751dca8ea01e@nixpkgs.nixlore.dev>
In-Reply-To: <383973@nixpkgs.nixlore.dev>
References: <383973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383973/commits/751dca8ea01ef0e4f168e6a3c2fd7bdbdc6e99cc
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/resolved.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 06deeb5eb14b..f7aeb4a105ab 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -15,21 +15,21 @@ let
     name:
     types.submodule {
       options = {
-        enable = {
+        enable = mkOption {
           default = true;
           type = types.bool;
           description = ''
             Whether to enable ${name} support.
           '';
         };
-        resolveOnly = {
+        resolveOnly = mkOption {
           default = false;
           type = types.bool;
           description = ''
             Only resolve, do not respond to incoming queries.
           '';
         };
-        openFirewall = {
+        openFirewall = mkOption {
           default = true;
           type = types.bool;
           description = ''
