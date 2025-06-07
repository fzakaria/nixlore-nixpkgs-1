From: "Murph Murphy" <murph@clurictec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isponsorblocktv: add darwin platforms
Date: Sat, 07 Jun 2025 21:16:42 +0000
Message-ID: <414850.patch.b2a84e5a6c55@nixpkgs.nixlore.dev>
In-Reply-To: <414850@nixpkgs.nixlore.dev>
References: <414850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414850/commits/b2a84e5a6c55fd35f3d5ba24f7f216a1d4895c6d
X-GitHub-Login: skeet70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are published osx artifacts and none of the python packages used are linux specific. Tested on OSX Sequoia with `--impure` and `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1` and confirmed that functionality fully works.
---
 pkgs/by-name/is/isponsorblocktv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/isponsorblocktv/package.nix b/pkgs/by-name/is/isponsorblocktv/package.nix
index dd5651d38efd..c74dd294cff6 100644
--- a/pkgs/by-name/is/isponsorblocktv/package.nix
+++ b/pkgs/by-name/is/isponsorblocktv/package.nix
@@ -59,6 +59,6 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ lukegb ];
     mainProgram = "iSponsorBlockTV";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
