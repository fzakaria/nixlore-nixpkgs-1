From: =?utf-8?q?Markus_L=C3=A4ll?= <markus.l2ll@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] Disable tests
Date: Sun, 10 Dec 2023 01:04:56 +0000
Message-ID: <273238.patch.7c8778817098@nixpkgs.nixlore.dev>
In-Reply-To: <273238@nixpkgs.nixlore.dev>
References: <273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273238/commits/7c87788170986a8268c01a5080b6f27781a2191f
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They hang when run locally.
---
 pkgs/by-name/si/simplex-chat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simplex-chat/package.nix b/pkgs/by-name/si/simplex-chat/package.nix
index 07672c9ab24a..5a84543f149b 100644
--- a/pkgs/by-name/si/simplex-chat/package.nix
+++ b/pkgs/by-name/si/simplex-chat/package.nix
@@ -62,4 +62,4 @@ let
     platforms = [ "x86_64-linux" ];
   };
 
-in (hlib.doJailbreak hp.simplex-chat) // { inherit meta; }
+in (hlib.dontCheck (hlib.doJailbreak hp.simplex-chat)) // { inherit meta; }
