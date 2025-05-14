From: "hustlerone" <nine-ball@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/luksroot: Handle PWD unlocking
Date: Wed, 14 May 2025 17:26:27 +0000
Message-ID: <407078.patch.ee73557c3316@nixpkgs.nixlore.dev>
In-Reply-To: <407078@nixpkgs.nixlore.dev>
References: <407078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407078/commits/ee73557c33164d2409c3f22cb88aa9e4b06ade83
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index af7362231ea5..213263d3cfe9 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -595,6 +595,7 @@ let
         let
           opts =
             v.crypttabExtraOpts
+            ++ optional true "tries=${builtins.toString v.passphraseRetries}"
             ++ optional v.allowDiscards "discard"
             ++ optionals v.bypassWorkqueues [
               "no-read-workqueue"
@@ -745,6 +746,16 @@ in
                   '';
                 };
 
+                passphraseRetries = mkOption {
+                  default = 0;
+                  example = 5;
+                  type = types.int;
+                  description = ''
+                    The amount of times the user is queried for a password.
+                    If set to 0, the user is queried for a password indefinetely.
+                  '';
+                };
+
                 keyFileTimeout = mkOption {
                   default = null;
                   example = 5;
