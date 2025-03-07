From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] quake3: fix mainProgram
Date: Fri, 07 Mar 2025 20:31:04 +0000
Message-ID: <388021.patch.65b3fa956f1a@nixpkgs.nixlore.dev>
In-Reply-To: <388021@nixpkgs.nixlore.dev>
References: <388021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388021/commits/65b3fa956f1a93d254b60780e1b6d4de66c36374
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes `nix run` invocations
---
 pkgs/games/quake3/wrapper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/quake3/wrapper/default.nix b/pkgs/games/quake3/wrapper/default.nix
index ce29fcbb9729..0a69a3ce39dc 100644
--- a/pkgs/games/quake3/wrapper/default.nix
+++ b/pkgs/games/quake3/wrapper/default.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation {
     '';
 
   meta = {
+    mainProgram = "${pname}";
     inherit ((lib.head paks).meta)
       description
       longDescription
