From: "Molly Miller" <mm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frr: make runtime directory world-readable
Date: Mon, 25 Nov 2024 09:30:00 +0000
Message-ID: <358930.patch.f014b0d41520@nixpkgs.nixlore.dev>
In-Reply-To: <358930@nixpkgs.nixlore.dev>
References: <358930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358930/commits/f014b0d415208d69572452af15f0d98990059d75
X-GitHub-Login: sysvinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FRR intends for non-root users to connect to the VTY sockets if they
are members of the frrvty group, however this is not possible if
non-root/non-frr users cannot access the runtime directory. The
sockets used by the FRR daemons for internal IPC are also created in
the runtime directory, however these are created with appropriately
restrictive permissions to prevent interference.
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
