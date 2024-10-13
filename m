From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] openspades: use meta.badPlatforms over meta.broken
Date: Sun, 13 Oct 2024 05:01:27 +0000
Message-ID: <348192.patch.053e65b21fd4@nixpkgs.nixlore.dev>
In-Reply-To: <348192@nixpkgs.nixlore.dev>
References: <348192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348192/commits/053e65b21fd4e7b092fa6b2460534cc471b67025
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openspades/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/openspades/default.nix b/pkgs/games/openspades/default.nix
index fd070312b1f9..d1fd3f6be718 100644
--- a/pkgs/games/openspades/default.nix
+++ b/pkgs/games/openspades/default.nix
@@ -64,7 +64,13 @@ stdenv.mkDerivation rec {
     license     = licenses.gpl3;
     platforms   = platforms.all;
     maintainers = with maintainers; [ abbradar azahi ];
-    # never built on aarch64-linux since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
+    badPlatforms = [
+      { isDarwin = true; }
+      # never built on aarch64-linux since first introduction in nixpkgs
+      {
+        isAarch64 = true;
+        isLinux = true;
+      }
+    ];
   };
 }
