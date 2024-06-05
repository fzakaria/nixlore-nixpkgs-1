From: "Justinas Stankevicius" <justinas@justinas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prowlarr: set HOME for the service
Date: Wed, 05 Jun 2024 20:47:52 +0000
Message-ID: <317554.patch.6e14231e83f1@nixpkgs.nixlore.dev>
In-Reply-To: <317554@nixpkgs.nixlore.dev>
References: <317554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317554/commits/6e14231e83f1d6da831c0007b3d59c34cdb8ba1c
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/prowlarr.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
index c94882a4f72a..e37f0dc36d14 100644
--- a/nixos/modules/services/misc/prowlarr.nix
+++ b/nixos/modules/services/misc/prowlarr.nix
@@ -34,6 +34,7 @@ in
         ExecStart = "${lib.getExe cfg.package} -nobrowser -data=/var/lib/prowlarr";
         Restart = "on-failure";
       };
+      environment.HOME = "/var/empty";
     };
 
     networking.firewall = mkIf cfg.openFirewall {
