From: "Talya Connor" <ashe@kivikakk.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/outline: remove non-existent systemd option
Date: Tue, 11 Mar 2025 04:30:27 +0000
Message-ID: <388886.patch.9173c8976403@nixpkgs.nixlore.dev>
In-Reply-To: <388886@nixpkgs.nixlore.dev>
References: <388886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388886/commits/9173c8976403e072129c50d62c0baa20335222ee
X-GitHub-Login: kivikakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe PrivateHome once existed? It doesn't now, though, and this is the
only instance of it in all of nixpkgs!

    Mar 11 15:18:28 kala systemd[1]: /etc/systemd/system/outline.service:46: Unknown key 'PrivateHome' in section [Service], ignoring.
---
 nixos/modules/services/web-apps/outline.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
index 801af166b0ff..c0791445e1cf 100644
--- a/nixos/modules/services/web-apps/outline.nix
+++ b/nixos/modules/services/web-apps/outline.nix
@@ -781,7 +781,6 @@ in
           Group = cfg.group;
           Restart = "always";
           ProtectSystem = "strict";
-          PrivateHome = true;
           PrivateTmp = true;
           UMask = "0007";
 
