From: "ahydronous" <57762816+ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tmp.nix: mount `/tmp` in a `tmpfs`
Date: Thu, 29 Aug 2024 13:18:19 +0000
Message-ID: <338181.patch.94d970d3e07d@nixpkgs.nixlore.dev>
In-Reply-To: <338181@nixpkgs.nixlore.dev>
References: <338181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338181/commits/94d970d3e07d384515eb96ca8dd0dd79ba53c27f
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/tmp.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
index 150f4adaf3ee..ebef9ffdfcf3 100644
--- a/nixos/modules/system/boot/tmp.nix
+++ b/nixos/modules/system/boot/tmp.nix
@@ -33,7 +33,8 @@ in
 
       useTmpfs = mkOption {
         type = types.bool;
-        default = false;
+        default = lib.versionAtLeast config.system.stateVersion "24.11";
+        defaultText = literalExpression "`true` if stateVersion is at least 24.11";
         description = ''
            Whether to mount a tmpfs on {file}`/tmp` during boot.
 
