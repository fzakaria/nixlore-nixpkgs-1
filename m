From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/spacenavd: add wantedBy for automatic startup
Date: Fri, 20 Dec 2024 10:49:26 +0000
Message-ID: <366768.patch.fc7aea9368cd@nixpkgs.nixlore.dev>
In-Reply-To: <366768@nixpkgs.nixlore.dev>
References: <366768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366768/commits/fc7aea9368cd4d688aa3ee0c56a029c8c21b2fad
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos currently does not respect the WantedBy directive from
the upstream service file (https://github.com/NixOS/nixpkgs/issues/81138)
---
 nixos/modules/services/hardware/spacenavd.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/spacenavd.nix b/nixos/modules/services/hardware/spacenavd.nix
index db3ab37dc267..ddc3f1dc1b59 100644
--- a/nixos/modules/services/hardware/spacenavd.nix
+++ b/nixos/modules/services/hardware/spacenavd.nix
@@ -17,7 +17,10 @@ in
   config = lib.mkIf cfg.enable {
     systemd = {
       packages = [ pkgs.spacenavd ];
-      services.spacenavd.enable = true;
+      services.spacenavd = {
+        enable = true;
+        wantedBy = [ "graphical.target" ];
+      };
     };
   };
 }
