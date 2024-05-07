From: "Jakob Klepp" <1183303+truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plantuml-server: remove unnecessary systemd option path
Date: Tue, 07 May 2024 17:18:13 +0000
Message-ID: <309893.patch.5afa8d15cb86@nixpkgs.nixlore.dev>
In-Reply-To: <309893@nixpkgs.nixlore.dev>
References: <309893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309893/commits/5afa8d15cb8621ec9d9cf08a3634c0e6dc6b10ea
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 pointed out that adding `/var/lib/plantuml/bin` to `PATH` is odd
---
 nixos/modules/services/web-apps/plantuml-server.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/plantuml-server.nix b/nixos/modules/services/web-apps/plantuml-server.nix
index 91a5be124d08..648a74c8b72a 100644
--- a/nixos/modules/services/web-apps/plantuml-server.nix
+++ b/nixos/modules/services/web-apps/plantuml-server.nix
@@ -97,7 +97,6 @@ in
     systemd.services.plantuml-server = {
       description = "PlantUML server";
       wantedBy = [ "multi-user.target" ];
-      path = [ cfg.home ];
 
       environment = {
         PLANTUML_LIMIT_SIZE = builtins.toString cfg.plantumlLimitSize;
