From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] nixos/frigate: allow GPU use for video acceleration
Date: Sat, 23 Nov 2024 00:05:58 +0000
Message-ID: <358277.patch.18b4fbf0ae01@nixpkgs.nixlore.dev>
In-Reply-To: <358277@nixpkgs.nixlore.dev>
References: <358277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358277/commits/18b4fbf0ae016a14d9aa7cd8d01955939320abe2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `render` group is required to acces the graphic cards decoding,
encoding and transcoding capabilities.

It is required for using fancy `ffmpeg.hwaccel-args` values, like
`preset-vaapi`.

(cherry picked from commit 7411b8562915f37d5dec7127b89cf34aabcc1424)
---
 nixos/modules/services/video/frigate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 43faa3a19ded..f04aed08f99a 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -566,7 +566,7 @@ in
 
         User = "frigate";
         Group = "frigate";
-        SupplementaryGroups = optionals withCoral [ "coral" ];
+        SupplementaryGroups = [ "render" ] ++ optionals withCoral [ "coral" ];
 
         UMask = "0027";
 
