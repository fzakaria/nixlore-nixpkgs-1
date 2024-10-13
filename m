From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: fix winetricks pango issue
Date: Sun, 13 Oct 2024 13:04:22 +0000
Message-ID: <348254.patch.9deaf6a6732b@nixpkgs.nixlore.dev>
In-Reply-To: <348254@nixpkgs.nixlore.dev>
References: <348254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348254/commits/9deaf6a6732b6c7232408f37abc1638c1614c8b9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pango is not properly identified when winetricks is being called
from Lutris.

(cherry picked from commit 8d7c2834d84e4635dc5be374f901d3f25f46a6bf)
---
 pkgs/applications/misc/lutris/fhsenv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/lutris/fhsenv.nix b/pkgs/applications/misc/lutris/fhsenv.nix
index acdbf8835e31..2281fe764570 100644
--- a/pkgs/applications/misc/lutris/fhsenv.nix
+++ b/pkgs/applications/misc/lutris/fhsenv.nix
@@ -127,7 +127,7 @@ in buildFHSEnv {
     libselinux
 
     # Winetricks
-    fribidi
+    fribidi pango
   ] ++ xorgDeps pkgs
     ++ gstreamerDeps pkgs
     ++ extraLibraries pkgs;
