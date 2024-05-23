From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rockbox-utility: add mainProgram
Date: Thu, 23 May 2024 19:41:54 +0000
Message-ID: <314074.patch.489b9be436a7@nixpkgs.nixlore.dev>
In-Reply-To: <314074@nixpkgs.nixlore.dev>
References: <314074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314074/commits/489b9be436a73352045bdbf145e8755ff812923f
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables usage of lib.getExe and nix run etc. As the binary name is
different from the pname, the defaulting-to-the-pname behaviour doesn't
work in this case.
---
 pkgs/tools/misc/rockbox-utility/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/rockbox-utility/default.nix b/pkgs/tools/misc/rockbox-utility/default.nix
index b5762fd651ab..ac5012275cbb 100644
--- a/pkgs/tools/misc/rockbox-utility/default.nix
+++ b/pkgs/tools/misc/rockbox-utility/default.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation  rec {
     description = "Open source firmware for digital music players";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ AndersonTorres goibhniu ];
+    mainProgram = "RockboxUtility";
     platforms = platforms.linux;
   };
 }
