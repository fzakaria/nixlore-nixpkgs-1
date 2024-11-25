From: "Evgeny Kurnevsky" <kurnevsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bloop: fix service
Date: Mon, 25 Nov 2024 10:42:55 +0000
Message-ID: <358951.patch.87647a1bf9e5@nixpkgs.nixlore.dev>
In-Reply-To: <358951@nixpkgs.nixlore.dev>
References: <358951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358951/commits/87647a1bf9e53820b3d64920bc4312d0daee495b
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bloop uses 'start' command now which starts daemon in the background
---
 nixos/modules/services/development/bloop.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/development/bloop.nix b/nixos/modules/services/development/bloop.nix
index c1180a8bbdd4..5796b1148b9f 100644
--- a/nixos/modules/services/development/bloop.nix
+++ b/nixos/modules/services/development/bloop.nix
@@ -43,8 +43,9 @@ in {
         PATH = mkForce "${makeBinPath [ config.programs.java.package ]}";
       };
       serviceConfig = {
-        Type        = "simple";
-        ExecStart   = "${pkgs.bloop}/bin/bloop server";
+        Type        = "forking";
+        ExecStart   = "${pkgs.bloop}/bin/bloop start";
+        ExecStop    = "${pkgs.bloop}/bin/bloop exit";
         Restart     = "always";
       };
     };
