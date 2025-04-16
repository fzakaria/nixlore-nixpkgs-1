From: "elliott-farrall" <108588212+elliott-farrall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana-to-nfy: allow null ntfyBAuthPass
Date: Wed, 16 Apr 2025 09:51:57 +0000
Message-ID: <399155.patch.9f2b551cb409@nixpkgs.nixlore.dev>
In-Reply-To: <399155@nixpkgs.nixlore.dev>
References: <399155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399155/commits/9f2b551cb40907f93156a65c157598c389e8d4e7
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
