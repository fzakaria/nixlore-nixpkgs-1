From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] lib/tests/release.nix: fix pkgs.lib error by passing lib
Date: Fri, 24 Nov 2023 16:49:07 +0000
Message-ID: <269674.patch.8bb66a4929ed@nixpkgs.nixlore.dev>
In-Reply-To: <269674@nixpkgs.nixlore.dev>
References: <269674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269674/commits/8bb66a4929ed907ac592a70cf0d123c1bef11f5d
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/release.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index ea6263ebf014..084fbd94d34c 100644
--- a/lib/tests/release.nix
+++ b/lib/tests/release.nix
@@ -25,8 +25,7 @@ in
       #   https://github.com/NixOS/nixpkgs/issues/272591
       #
       [(import ../../pkgs/test/release {
-        inherit pkgs;
-        pkgs-path = pkgs.path;
+        inherit pkgs lib nix;
       })]
     ;
 
