From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/navidrome: set empty settings default
Date: Sat, 18 May 2024 04:38:41 +0000
Message-ID: <312591.patch.90916525a65e@nixpkgs.nixlore.dev>
In-Reply-To: <312591@nixpkgs.nixlore.dev>
References: <312591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312591/commits/90916525a65e072d8e0f2db33f316827309ebcb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will not affect the options, but allows to not configure settings at
all, if you don't need to. Unbreaks the NixOS test, which relies on this
behavior.

Fixes: #312757
---
 nixos/modules/services/audio/navidrome.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index ca1cd6ca43af..623a172e4f9b 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -25,6 +25,7 @@ in
           Address = "127.0.0.1";
           Port = 4533;
         };
+        default = { };
         example = {
           MusicFolder = "/mnt/music";
         };
