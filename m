From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] docker: use lib.versionOlder in literalExpression
Date: Wed, 16 Oct 2024 08:54:01 +0000
Message-ID: <348983.patch.a96e4d9bfe33@nixpkgs.nixlore.dev>
In-Reply-To: <348983@nixpkgs.nixlore.dev>
References: <348983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348983/commits/a96e4d9bfe337cf7b795658ee7409811094a2196
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index 456fd77081e2..741828c7468a 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -60,7 +60,7 @@ in
               # Prior to NixOS 24.11, this was set to true by default, while upstream defaulted to false.
               # Keep the option unset to follow upstream defaults
               default = versionOlder config.system.stateVersion "24.11";
-              defaultText = literalExpression "versionOlder config.system.stateVersion \"24.11\"";
+              defaultText = literalExpression "lib.versionOlder config.system.stateVersion \"24.11\"";
               description = ''
                 Allow dockerd to be restarted without affecting running container.
                 This option is incompatible with docker swarm.
