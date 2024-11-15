From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] bun: disable hanging x86_64-darwin Hydra build
Date: Fri, 15 Nov 2024 16:25:26 +0000
Message-ID: <356213.patch.c3dba10c4d28@nixpkgs.nixlore.dev>
In-Reply-To: <356213@nixpkgs.nixlore.dev>
References: <356213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356213/commits/c3dba10c4d282957cb06eba585141430286e6170
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixpkgs/trunk/bun.x86_64-darwin
(cherry picked from commit f28717d9099c07c4a58b66f795248583a7a5aa39)
---
 pkgs/by-name/bu/bun/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
index 67f147950d36..05dd0f6d2df1 100644
--- a/pkgs/by-name/bu/bun/package.nix
+++ b/pkgs/by-name/bu/bun/package.nix
@@ -97,5 +97,8 @@ stdenvNoCC.mkDerivation rec {
     # Broken for Musl at 2024-01-13, tracking issue:
     # https://github.com/NixOS/nixpkgs/issues/280716
     broken = stdenvNoCC.hostPlatform.isMusl;
+
+    # Hangs when run via Rosetta 2 on Apple Silicon
+    hydraPlatforms = lib.lists.remove "x86_64-darwin" lib.platforms.all;
   };
 }
