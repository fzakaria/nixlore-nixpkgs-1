From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] librsb: mark as broken
Date: Sun, 30 Mar 2025 01:13:54 +0000
Message-ID: <394495.patch.1672bf352f7f@nixpkgs.nixlore.dev>
In-Reply-To: <394495@nixpkgs.nixlore.dev>
References: <394495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394495/commits/1672bf352f7f91af92b637a7fc9a1018b627269c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librsb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/librsb/default.nix b/pkgs/development/libraries/librsb/default.nix
index ea5e2c0135e6..e878e84e8d18 100644
--- a/pkgs/development/libraries/librsb/default.nix
+++ b/pkgs/development/libraries/librsb/default.nix
@@ -97,7 +97,7 @@ stdenv.mkDerivation rec {
     license = with lib.licenses; [ lgpl3Plus ];
     maintainers = with lib.maintainers; [ KarlJoad ];
     platforms = lib.platforms.all;
-    # ./rsb_common.h:56:10: fatal error: 'omp.h' file not found
-    broken = stdenv.hostPlatform.isDarwin;
+    # linking errors such as 'undefined reference to `gzungetc'
+    broken = true;
   };
 }
