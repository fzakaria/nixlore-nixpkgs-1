From: "Gabriella Gonzalez" <GenuineGabriella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/bash: Reset title bar when logging out of remote NixOS system
Date: Sun, 30 Mar 2025 01:34:39 +0000
Message-ID: <394498.patch.a91203013573@nixpkgs.nixlore.dev>
In-Reply-To: <394498@nixpkgs.nixlore.dev>
References: <394498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394498/commits/a9120301357384de52f74daf7da6ee92b1c3c120
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an issue where the title bar is permanently clobbered when
you SSH into a remote NixOS system and then log out.  The solution is
to reset the title bar upon logout.
---
 nixos/modules/programs/bash/bash.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index 6acbea562822..05b41ae619fc 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -112,7 +112,14 @@ in
       };
 
       logout = lib.mkOption {
-        default = "";
+        # Reset the title bar when logging out.  This protects against a remote
+        # NixOS system clobbering your local terminal's title bar when you SSH
+        # into the remote NixOS system and then log out.
+        #
+        # For more details, see: https://superuser.com/a/339946
+        default = ''
+          printf '\e]0;\a'
+        '';
         description = ''
           Shell script code called during login bash shell logout.
         '';
