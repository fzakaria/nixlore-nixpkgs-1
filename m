From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] space-orbit: use meta.badPlatforms over meta.broken
Date: Sun, 13 Oct 2024 05:01:29 +0000
Message-ID: <348192.patch.fb8b3bf66e1d@nixpkgs.nixlore.dev>
In-Reply-To: <348192@nixpkgs.nixlore.dev>
References: <348192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348192/commits/fb8b3bf66e1d9fe891cb539a3544810d916cd5df
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/space-orbit/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/space-orbit/package.nix b/pkgs/by-name/sp/space-orbit/package.nix
index c5bd6fdf77f0..e904b3e90fa6 100644
--- a/pkgs/by-name/sp/space-orbit/package.nix
+++ b/pkgs/by-name/sp/space-orbit/package.nix
@@ -38,10 +38,12 @@ EOF
   '';
 
   meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Space combat simulator";
     mainProgram = "space-orbit";
     license = licenses.gpl2Plus;
     platforms = platforms.all;
+    badPlatforms = [
+      { isDarwin = true; }
+    ];
   };
 }
