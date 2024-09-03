From: "Justinas Stankevicius" <justinas@justinas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prowlarr: set HOME for the service
Date: Tue, 03 Sep 2024 10:08:39 +0000
Message-ID: <339223.patch.db4e63a4e257@nixpkgs.nixlore.dev>
In-Reply-To: <339223@nixpkgs.nixlore.dev>
References: <339223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339223/commits/db4e63a4e2570301c56c4a3e892690343562b036
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6e14231e83f1d6da831c0007b3d59c34cdb8ba1c)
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
