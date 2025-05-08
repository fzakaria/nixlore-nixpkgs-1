From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nix-optimise: allow dates to be a single line str
Date: Thu, 08 May 2025 12:29:00 +0000
Message-ID: <405219.patch.57d05a1cbe43@nixpkgs.nixlore.dev>
In-Reply-To: <405219@nixpkgs.nixlore.dev>
References: <405219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405219/commits/57d05a1cbe4335d7634387484544210cd8daac1f
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-optimise.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-optimise.nix b/nixos/modules/services/misc/nix-optimise.nix
index 42f60b77a5b4..3581b95ce18a 100644
--- a/nixos/modules/services/misc/nix-optimise.nix
+++ b/nixos/modules/services/misc/nix-optimise.nix
@@ -15,7 +15,8 @@ in
 
       dates = lib.mkOption {
         default = [ "03:45" ];
-        type = with lib.types; listOf str;
+        apply = lib.toList;
+        type = with lib.types; either singleLineStr (listOf str);
         description = ''
           Specification (in the format described by
           {manpage}`systemd.time(7)`) of the time at
