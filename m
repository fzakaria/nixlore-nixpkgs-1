From: "Molly Miller" <mm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frr: make runtime directory world-readable
Date: Tue, 03 Dec 2024 15:35:36 +0000
Message-ID: <361475.patch.9fd387bebbdb@nixpkgs.nixlore.dev>
In-Reply-To: <361475@nixpkgs.nixlore.dev>
References: <361475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361475/commits/9fd387bebbdbb4db33982185a8b3638cd96f6fe2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FRR intends for non-root users to connect to the VTY sockets if they
are members of the frrvty group, however this is not possible if
non-root/non-frr users cannot access the runtime directory. The
sockets used by the FRR daemons for internal IPC are also created in
the runtime directory, however these are created with appropriately
restrictive permissions to prevent interference.

(cherry picked from commit f014b0d415208d69572452af15f0d98990059d75)
---
 nixos/modules/services/networking/frr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/frr.nix b/nixos/modules/services/networking/frr.nix
index a70d1dd6554f..3ffd1c3f070a 100644
--- a/nixos/modules/services/networking/frr.nix
+++ b/nixos/modules/services/networking/frr.nix
@@ -220,7 +220,7 @@ in
         '';
       };
 
-      systemd.tmpfiles.rules = [ "d /run/frr 0750 frr frr -" ];
+      systemd.tmpfiles.rules = [ "d /run/frr 0755 frr frr -" ];
 
       systemd.services.frr = {
         description = "FRRouting";
