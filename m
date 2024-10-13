From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] snipes: use meta.badPlatforms over meta.broken
Date: Sun, 13 Oct 2024 05:01:28 +0000
Message-ID: <348192.patch.afe34bff5986@nixpkgs.nixlore.dev>
In-Reply-To: <348192@nixpkgs.nixlore.dev>
References: <348192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348192/commits/afe34bff5986b71cbc9dc89ddc2b7d6c51d4c6b6
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snipes/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sn/snipes/package.nix b/pkgs/by-name/sn/snipes/package.nix
index 7212d6d81670..1794a5177f5b 100644
--- a/pkgs/by-name/sn/snipes/package.nix
+++ b/pkgs/by-name/sn/snipes/package.nix
@@ -37,11 +37,14 @@ in stdenv.mkDerivation {
   '';
 
   meta = with lib; {
-    description = "Modern port of the classic 1982 text-mode game Snipes";
-    mainProgram = "snipes";
-    homepage    = "https://www.vogons.org/viewtopic.php?f=7&t=49073";
-    license     = licenses.free; # This reverse-engineered source code is released with the original authors' permission.
-    maintainers = with maintainers; [ peterhoeg cybershadow ];
-    broken      = stdenv.hostPlatform.isDarwin; # not supported upstream - https://github.com/Davidebyzero/Snipes/issues/8#issuecomment-433720046
+    description  = "Modern port of the classic 1982 text-mode game Snipes";
+    mainProgram  = "snipes";
+    homepage     = "https://www.vogons.org/viewtopic.php?f=7&t=49073";
+    license      = licenses.free; # This reverse-engineered source code is released with the original authors' permission.
+    maintainers  = with maintainers; [ peterhoeg cybershadow ];
+    badPlatforms = [
+      # not supported upstream - https://github.com/Davidebyzero/Snipes/issues/8#issuecomment-433720046
+      { isDarwin = true; }
+    ];
   };
 }
