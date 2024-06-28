From: "abysssol" <abysssol@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/ollama: remove `linuxPackages` override
Date: Fri, 28 Jun 2024 22:05:03 +0000
Message-ID: <323249.patch.bf91b72c06d5@nixpkgs.nixlore.dev>
In-Reply-To: <323249@nixpkgs.nixlore.dev>
References: <323249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323249/commits/bf91b72c06d5fefae1987d3d5e7e49a7550a7118
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`linuxPackages.nvidia_x11` is no longer used by the `ollama` package.
---
 nixos/modules/services/misc/ollama.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index c460514783ef..a0a32f1702bf 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -5,9 +5,6 @@ let
   cfg = config.services.ollama;
   ollamaPackage = cfg.package.override {
     inherit (cfg) acceleration;
-    linuxPackages = config.boot.kernelPackages // {
-      nvidia_x11 = config.hardware.nvidia.package;
-    };
   };
 in
 {
