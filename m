From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lib/tests/release.nix: fix pkgs.lib error by passing lib
Date: Tue, 11 Jun 2024 01:59:18 +0000
Message-ID: <318942.patch.e4df0129a73d@nixpkgs.nixlore.dev>
In-Reply-To: <318942@nixpkgs.nixlore.dev>
References: <318942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318942/commits/e4df0129a73d91eca342c7313194654196f4c6aa
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8bb66a4929ed907ac592a70cf0d123c1bef11f5d)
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
 
