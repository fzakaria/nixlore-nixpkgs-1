From: "tv" <tv@krebsco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qmk: ensure plugdev groups exists
Date: Wed, 06 Dec 2023 16:39:25 +0000
Message-ID: <272506.patch.552de8074b4d@nixpkgs.nixlore.dev>
In-Reply-To: <272506@nixpkgs.nixlore.dev>
References: <272506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272506/commits/552de8074b4da8c44d23e492c7dcec7e43e0bae4
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QMK's udev rules are setting hidraw devices's group to plugdev.
---
 nixos/modules/hardware/keyboard/qmk.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/hardware/keyboard/qmk.nix b/nixos/modules/hardware/keyboard/qmk.nix
index df3bcaeccd2e..d95d36dedb44 100644
--- a/nixos/modules/hardware/keyboard/qmk.nix
+++ b/nixos/modules/hardware/keyboard/qmk.nix
@@ -12,5 +12,6 @@ in
 
   config = mkIf cfg.enable {
     services.udev.packages = [ pkgs.qmk-udev-rules ];
+    users.groups.plugdev = {};
   };
 }
