From: =?utf-8?q?Rasmus_Pr=C3=A9centh?= <rasmus@precenth.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/docker-registry: fix extraConfig docs
Date: Fri, 18 Oct 2024 09:43:23 +0000
Message-ID: <349495.patch.00e1112f9b7b@nixpkgs.nixlore.dev>
In-Reply-To: <349495@nixpkgs.nixlore.dev>
References: <349495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349495/commits/00e1112f9b7b14bc1b10fdbf7e9b6e6b080dc4d6
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: teutat3s <10206665+teutat3s@users.noreply.github.com>
---
 nixos/modules/services/misc/docker-registry.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/docker-registry.nix b/nixos/modules/services/misc/docker-registry.nix
index 99d5e3e1804a..76fc16020d32 100644
--- a/nixos/modules/services/misc/docker-registry.nix
+++ b/nixos/modules/services/misc/docker-registry.nix
@@ -96,7 +96,12 @@ in {
 
     extraConfig = lib.mkOption {
       description = ''
-        Docker extra registry configuration via environment variables.
+        Docker extra registry configuration.
+      '';
+      example = lib.literalExpression ''
+        {
+          log.level = "debug";
+        }
       '';
       default = {};
       type = lib.types.attrs;
