From: "Ex-32" <jenna@fligor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/binfmt: added assertion to prevent emulation of current system should fix https://github.com/NixOS/nixpkgs/issues/218465
Date: Tue, 19 Dec 2023 19:37:53 +0000
Message-ID: <275485.patch.c82896c29284@nixpkgs.nixlore.dev>
In-Reply-To: <275485@nixpkgs.nixlore.dev>
References: <275485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275485/commits/c82896c292841e755ee75b172e3a9649b59d9ca0
X-GitHub-Login: Ex-32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/binfmt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
index d16152ab9dec..9639d67abe61 100644
--- a/nixos/modules/system/boot/binfmt.nix
+++ b/nixos/modules/system/boot/binfmt.nix
@@ -281,7 +281,7 @@ in {
   };
 
   config = {
-    boot.binfmt.registrations = builtins.listToAttrs (map (system: {
+    boot.binfmt.registrations = builtins.listToAttrs (map (system: assert system != pkgs.system; {
       name = system;
       value = { config, ... }: let
         interpreter = getEmulator system;
