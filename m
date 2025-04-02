From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbotPackages: fix top-level definition
Date: Wed, 02 Apr 2025 07:20:20 +0000
Message-ID: <395404.patch.60318c179054@nixpkgs.nixlore.dev>
In-Reply-To: <395404@nixpkgs.nixlore.dev>
References: <395404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395404/commits/60318c179054fc68c445a259430cd5286a08d0b8
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5e04f33882e..2e74828058e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1844,7 +1844,7 @@ with pkgs;
   bucklespring-x11 = callPackage ../applications/audio/bucklespring { legacy = true; };
 
   buildbotPackages = recurseIntoAttrs (
-    python3.pkgs.callPackage ../development/tools/continuous-integration/buildbot { }
+    callPackage ../development/tools/continuous-integration/buildbot { }
   );
   inherit (buildbotPackages)
     buildbot
