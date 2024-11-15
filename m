From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] firefly-iii: disable hanging darwin Hydra builds
Date: Fri, 15 Nov 2024 16:25:23 +0000
Message-ID: <356213.patch.8ef3fb5ceea3@nixpkgs.nixlore.dev>
In-Reply-To: <356213@nixpkgs.nixlore.dev>
References: <356213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356213/commits/8ef3fb5ceea384613d62bbe5234179c80ded4702
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixpkgs/trunk/firefly-iii.aarch64-darwin/all
(cherry picked from commit 36747427fcb4985f0f3b9227a2a05e923d99bc34)
---
 pkgs/by-name/fi/firefly-iii/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
index d3510ce80282..fadebfaa2cc2 100644
--- a/pkgs/by-name/fi/firefly-iii/package.nix
+++ b/pkgs/by-name/fi/firefly-iii/package.nix
@@ -88,5 +88,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/firefly-iii/firefly-iii";
     license = lib.licenses.agpl3Only;
     maintainers = [ lib.maintainers.savyajha lib.maintainers.patrickdag ];
+    hydraPlatforms = lib.platforms.linux; # build hangs on both Darwin platforms, needs investigation
   };
 })
