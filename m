From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualisation/docker: fix nvidia container wrapper
Date: Tue, 27 May 2025 09:35:28 +0000
Message-ID: <411345.patch.9e6003f0d5b1@nixpkgs.nixlore.dev>
In-Reply-To: <411345@nixpkgs.nixlore.dev>
References: <411345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411345/commits/9e6003f0d5b14d71c9518c3c1a7612ab87b286c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7e42e4431b0692c4968c4114d977aa311969a774)
---
 nixos/modules/virtualisation/docker.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index 12a950aa3cf3..e67ec76c4dea 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -355,7 +355,7 @@ in
             # the `--runtime=nvidia` approach to expose
             # GPU's. Starting with Docker > 25, CDI can be used
             # instead, removing the need for runtime wrappers.
-            path = lib.getExe' pkgs.nvidia-docker "nvidia-container-runtime.legacy";
+            path = lib.getExe' (lib.getOutput "tools" config.hardware.nvidia-container-toolkit.package) "nvidia-container-runtime";
           };
         };
       };
