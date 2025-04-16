From: "elliott-farrall" <108588212+elliott-farrall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana-to-nfy: allow null ntfyBAuthPass
Date: Wed, 16 Apr 2025 09:44:50 +0000
Message-ID: <399154.patch.e6c7951d97f6@nixpkgs.nixlore.dev>
In-Reply-To: <399154@nixpkgs.nixlore.dev>
References: <399154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399154/commits/e6c7951d97f60b3a5ef5fd558c126d4673bae4fb
X-GitHub-Login: elliott-farrall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although setting `ntfyBAuthPass = null` is supposed to be supported (it is the default), this would not work due to an incorrect type setting for the option.
---
 nixos/modules/services/monitoring/grafana-to-ntfy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/grafana-to-ntfy.nix b/nixos/modules/services/monitoring/grafana-to-ntfy.nix
index 66e338d7b2c6..63c540ffeeb5 100644
--- a/nixos/modules/services/monitoring/grafana-to-ntfy.nix
+++ b/nixos/modules/services/monitoring/grafana-to-ntfy.nix
@@ -33,7 +33,7 @@ in
         };
 
         ntfyBAuthPass = lib.mkOption {
-          type = lib.types.path;
+          type = lib.types.nullOr lib.types.path;
           description = ''
             The path to the password for the specified ntfy-sh user.
             Setting this option is required when using a ntfy-sh instance with access control enabled.
