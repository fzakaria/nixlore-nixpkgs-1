From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: fix --specialisation with remote builder and target
Date: Tue, 13 Feb 2024 17:10:51 +0000
Message-ID: <288610.patch.a77bfd0f1528@nixpkgs.nixlore.dev>
In-Reply-To: <288610@nixpkgs.nixlore.dev>
References: <288610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288610/commits/a77bfd0f1528be2e885e4c4c8d41e70dfa6bae0d
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #286066.
---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 2051368a49f6..3ac165f95c75 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -791,7 +791,13 @@ if [[ "$action" = switch || "$action" = boot || "$action" = test || "$action" =
     else
         cmd+=("$pathToConfig/specialisation/$specialisation/bin/switch-to-configuration")
 
-        if [[ ! -f "${cmd[-1]}" ]]; then
+        if [ -z "$targetHost" ]; then
+            specialisationExists=$(test -f "${cmd[-1]}")
+        else
+            specialisationExists=$(targetHostCmd test -f "${cmd[-1]}")
+        fi
+
+        if ! $specialisationExists; then
             log "error: specialisation not found: $specialisation"
             exit 1
         fi
