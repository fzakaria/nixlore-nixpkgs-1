From: "ob7" <dev@ob7.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add comment about xserver autorun
Date: Sat, 07 Dec 2024 18:49:32 +0000
Message-ID: <362902.patch.7648a005b1d4@nixpkgs.nixlore.dev>
In-Reply-To: <362902@nixpkgs.nixlore.dev>
References: <362902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362902/commits/7648a005b1d42470341a5a65fc955cc031e799f4
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index e7c4d04c9d8b..71fb926123a4 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -220,6 +220,11 @@ in
         default = true;
         description = ''
           Whether to start the X server automatically.
+
+          ::: {.note}
+          If false, `systemd.defaultUnit = lib.mkForce "multi-user.target";`
+          may need to be set for this option to take effect.
+          :::
         '';
       };
 
