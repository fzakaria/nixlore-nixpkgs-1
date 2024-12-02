From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/53] nixos/services.pdns-recursor: fmt
Date: Mon, 02 Dec 2024 23:41:55 +0000
Message-ID: <361256.patch.5253f58571c1@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/5253f58571c1131a7366967d15dab04a764f0eb5
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pdns-recursor.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
index b9ccd376855c..f393815dbd9c 100644
--- a/nixos/modules/services/networking/pdns-recursor.nix
+++ b/nixos/modules/services/networking/pdns-recursor.nix
@@ -36,7 +36,9 @@ let
       "";
 
   configDir = pkgs.writeTextDir "recursor.conf" (
-    lib.concatStringsSep "\n" (lib.flip lib.mapAttrsToList cfg.settings (name: val: "${name}=${serialize val}"))
+    lib.concatStringsSep "\n" (
+      lib.flip lib.mapAttrsToList cfg.settings (name: val: "${name}=${serialize val}")
+    )
   );
 
   mkDefaultAttrs = lib.mapAttrs (n: v: lib.mkDefault v);
