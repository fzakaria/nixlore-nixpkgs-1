From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/nix-channel: Highlight and tidy the warnings
Date: Sun, 30 Jun 2024 15:45:16 +0000
Message-ID: <323613.patch.34fee8c804ed@nixpkgs.nixlore.dev>
In-Reply-To: <323613@nixpkgs.nixlore.dev>
References: <323613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323613/commits/34fee8c804ed6649b18c1716f021540f616c4e68
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix-channel.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
index 772831ab6d17..a6bef3f6192f 100644
--- a/nixos/modules/config/nix-channel.nix
+++ b/nixos/modules/config/nix-channel.nix
@@ -101,23 +101,25 @@ in
 
     system.activationScripts.no-nix-channel = mkIf (!cfg.channel.enable)
       (stringAfter [ "etc" "users" ] ''
+        explainChannelWarning=0
         if [ -e "/root/.nix-defexpr/channels" ]; then
-            echo "WARNING: /root/.nix-defexpr/channels exists, but channels have been disabled." 1>&2
-            echo "Due to https://github.com/NixOS/nix/issues/9574, Nix may still use these channels when NIX_PATH is unset." 1>&2
-            echo "Delete the above directory to prevent this." 1>&2
+            warn '/root/.nix-defexpr/channels exists, but channels have been disabled.'
+            explainChannelWarning=1
         fi
         if [ -e "/nix/var/nix/profiles/per-user/root/channels" ]; then
-            echo "WARNING: /nix/var/nix/profiles/per-user/root/channels exists, but channels have been disabled." 1>&2
-            echo "Due to https://github.com/NixOS/nix/issues/9574, Nix may still use these channels when NIX_PATH is unset." 1>&2
-            echo "Delete the above directory to prevent this." 1>&2
+            warn "/nix/var/nix/profiles/per-user/root/channels exists, but channels have been disabled."
+            explainChannelWarning=1
         fi
         getent passwd | while IFS=: read -r _ _ _ _ _ home _ ; do
             if [ -n  "$home" -a -e "$home/.nix-defexpr/channels" ]; then
-                echo "WARNING: $home/.nix-defexpr/channels exists, but channels have been disabled." 1>&2
-                echo "Due to https://github.com/NixOS/nix/issues/9574, Nix may still use these channels when NIX_PATH is unset." 1>&2
-                echo "Delete the above directory to prevent this." 1>&2
+                warn "$home/.nix-defexpr/channels exists, but channels have been disabled." 1>&2
+                explainChannelWarning=1
             fi
         done
+        if [ $explainChannelWarning -eq 1 ]; then
+            echo "Due to https://github.com/NixOS/nix/issues/9574, Nix may still use these channels when NIX_PATH is unset." 1>&2
+            echo "Delete the above directory or directories to prevent this." 1>&2
+        fi
       '');
   };
 }
