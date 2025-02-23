From: "A1ca7raz" <7345998+A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dmlive: use ffmpeg_6
Date: Sun, 23 Feb 2025 19:22:32 +0000
Message-ID: <384589.patch.172ad3c95a71@nixpkgs.nixlore.dev>
In-Reply-To: <384589@nixpkgs.nixlore.dev>
References: <384589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384589/commits/172ad3c95a71672d2fce830fc8890fb2c110611c
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmlive/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dm/dmlive/package.nix b/pkgs/by-name/dm/dmlive/package.nix
index 2bdbb87d98df..bbefafaad460 100644
--- a/pkgs/by-name/dm/dmlive/package.nix
+++ b/pkgs/by-name/dm/dmlive/package.nix
@@ -6,7 +6,7 @@
   makeWrapper,
   openssl,
   mpv,
-  ffmpeg,
+  ffmpeg_6,
   nodejs,
 }:
 
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage {
     wrapProgram "$out/bin/dmlive" --suffix PATH : "${
       lib.makeBinPath [
         mpv
-        ffmpeg
+        ffmpeg_6
         nodejs
       ]
     }"
