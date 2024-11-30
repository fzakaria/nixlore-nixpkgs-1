From: "Mark Sagi-Kazar" <mark.sagikazar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lnav: remove optional dependency on gpm on darwin
Date: Sat, 30 Nov 2024 09:18:04 +0000
Message-ID: <360350.patch.566eb3f03bb6@nixpkgs.nixlore.dev>
In-Reply-To: <360350@nixpkgs.nixlore.dev>
References: <360350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360350/commits/566eb3f03bb6e41bd7154c3b7235cdc4531d5301
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mark Sagi-Kazar <mark.sagikazar@gmail.com>
---
 pkgs/by-name/ln/lnav/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ln/lnav/package.nix b/pkgs/by-name/ln/lnav/package.nix
index e498376f1db3..66ec5ba578c4 100644
--- a/pkgs/by-name/ln/lnav/package.nix
+++ b/pkgs/by-name/ln/lnav/package.nix
@@ -48,9 +48,8 @@ stdenv.mkDerivation rec {
     readline
     sqlite
     curl
-    gpm
     libarchive
-  ];
+  ] ++ lib.optional (!stdenv.isDarwin) gpm;
 
   preConfigure = ''
     ./autogen.sh
