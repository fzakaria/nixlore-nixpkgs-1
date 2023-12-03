From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lib/tests/release.nix: revert temporary migration mechanism
Date: Sun, 03 Dec 2023 06:14:05 +0000
Message-ID: <271819.patch.eb6fca5848ae@nixpkgs.nixlore.dev>
In-Reply-To: <271819@nixpkgs.nixlore.dev>
References: <271819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271819/commits/eb6fca5848aeab7bb1ed03d3439fb6a915b9fe9e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/release.nix | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index 218e9056004b..843180490bb2 100644
--- a/lib/tests/release.nix
+++ b/lib/tests/release.nix
@@ -67,18 +67,5 @@ let
 in
   pkgs.symlinkJoin {
     name = "nixpkgs-lib-tests";
-    paths = map testWithNix nixVersions ++
-
-      #
-      # TEMPORARY MIGRATION MECHANISM
-      #
-      # This comment and the expression which follows it should be
-      # removed once the following PR has merged to ofborg and been
-      # deployed:
-      #
-      #   https://github.com/NixOS/ofborg/pull/660
-      #
-      [(import ../../pkgs/test/release {})]
-    ;
-
+    paths = map testWithNix nixVersions;
   }
