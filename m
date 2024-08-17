From: "Gabriella Gonzalez" <GenuineGabriella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Fix `docker load` command
Date: Sat, 17 Aug 2024 17:48:51 +0000
Message-ID: <335430.patch.70ebf7649e74@nixpkgs.nixlore.dev>
In-Reply-To: <335430@nixpkgs.nixlore.dev>
References: <335430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335430/commits/70ebf7649e74c7068f253742918a5e2501b63ab7
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was actually way off.  Whoops! 😅
---
 nixos/modules/virtualisation/oci-containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index 1e71c549114b..85f674b5e2cb 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -295,7 +295,7 @@ let
           ${cfg.backend} load -i ${container.imageFile}
         ''}
         ${optionalString (container.imageStream != null) ''
-          ${cfg.backend} load < $(${lib.getExe container.imageStream})
+          ${container.imageStream} | ${cfg.backend} load
         ''}
         ${optionalString (cfg.backend == "podman") ''
           rm -f /run/podman-${escapedName}.ctr-id
