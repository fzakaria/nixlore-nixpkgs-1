From: "PedroHLC" <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gamescope: expose gamescopectl
Date: Mon, 26 Aug 2024 11:37:10 +0000
Message-ID: <337449.patch.61dfef9a3dcc@nixpkgs.nixlore.dev>
In-Reply-To: <337449@nixpkgs.nixlore.dev>
References: <337449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337449/commits/61dfef9a3dcc8410c14d38777d1beb059d217c1f
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gamescope.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/gamescope.nix b/nixos/modules/programs/gamescope.nix
index 6a0b0a8fbddd..ccd4fd448a8f 100644
--- a/nixos/modules/programs/gamescope.nix
+++ b/nixos/modules/programs/gamescope.nix
@@ -17,6 +17,7 @@ let
       mkdir -p $out/bin
       makeWrapper ${cfg.package}/bin/gamescope $out/bin/gamescope --inherit-argv0 \
         ${builtins.toString wrapperArgs}
+      ln -s ${cfg.package}/bin/gamescopectl $out/bin/gamescopectl
     '';
 in
 {
