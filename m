From: "alex" <alexostresso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/evremap: use nixfmt
Date: Sat, 07 Dec 2024 03:08:12 +0000
Message-ID: <362661.patch.cee45b14e621@nixpkgs.nixlore.dev>
In-Reply-To: <362661@nixpkgs.nixlore.dev>
References: <362661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362661/commits/cee45b14e621b4acc76b5cc01681d84cf9e54c07
X-GitHub-Login: pixL404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/evremap.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/evremap.nix b/nixos/modules/services/misc/evremap.nix
index 3d8fcf51e5ef..6fffc62f6eef 100644
--- a/nixos/modules/services/misc/evremap.nix
+++ b/nixos/modules/services/misc/evremap.nix
@@ -70,7 +70,7 @@ in
             description = ''
               If you have multiple devices with the same name, you can optionally
               specify this attribute.
-              
+
               If available, the value will be printed when running `evremap list-devices` with elevated permissions.
             '';
           };
@@ -129,7 +129,9 @@ in
       description = "evremap - keyboard input remapper";
       wantedBy = [ "multi-user.target" ];
 
-      script = "${lib.getExe pkgs.evremap} remap ${format.generate "evremap.toml" (lib.attrsets.filterAttrs (n: v: v != null) cfg.settings)}";
+      script = "${lib.getExe pkgs.evremap} remap ${
+        format.generate "evremap.toml" (lib.attrsets.filterAttrs (n: v: v != null) cfg.settings)
+      }";
 
       serviceConfig = {
         DynamicUser = true;
