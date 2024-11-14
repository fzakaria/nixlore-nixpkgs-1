From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/mopidy: use lib.getExe
Date: Thu, 14 Nov 2024 22:41:37 +0000
Message-ID: <356021.patch.9262fc48f95d@nixpkgs.nixlore.dev>
In-Reply-To: <356021@nixpkgs.nixlore.dev>
References: <356021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356021/commits/9262fc48f95daf53b1cc6297f53eace38656aeb3
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/mopidy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
index a83c4fbc0006..8ed701f9c9e4 100644
--- a/nixos/modules/services/audio/mopidy.nix
+++ b/nixos/modules/services/audio/mopidy.nix
@@ -13,7 +13,7 @@ let
     pathsToLink = [ "/${pkgs.mopidyPackages.python.sitePackages}" ];
     nativeBuildInputs = [ pkgs.makeWrapper ];
     postBuild = ''
-      makeWrapper ${pkgs.mopidy}/bin/mopidy $out/bin/mopidy \
+      makeWrapper ${lib.getExe pkgs.mopidy} $out/bin/mopidy \
         --prefix PYTHONPATH : $out/${pkgs.mopidyPackages.python.sitePackages}
     '';
   };
