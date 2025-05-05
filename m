From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] SDL2_classic: fix update script
Date: Mon, 05 May 2025 22:25:25 +0000
Message-ID: <404500.patch.df482fb6c722@nixpkgs.nixlore.dev>
In-Reply-To: <404500@nixpkgs.nixlore.dev>
References: <404500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404500/commits/df482fb6c722fe02917fe81c153b2a3c85532a6a
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the more specific regex it considered 3.x releases for updates.
---
 pkgs/by-name/sd/SDL2_classic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/SDL2_classic/package.nix b/pkgs/by-name/sd/SDL2_classic/package.nix
index 040917569f8e..4db7c9f90c0c 100644
--- a/pkgs/by-name/sd/SDL2_classic/package.nix
+++ b/pkgs/by-name/sd/SDL2_classic/package.nix
@@ -211,7 +211,7 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
-        "release-(.*)"
+        "release-(2\\..*)"
       ];
     };
     tests = {
