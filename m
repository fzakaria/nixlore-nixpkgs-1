From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Back out "bats-extras: disable test to fix bat-extras.batdiff build"
Date: Sat, 24 Aug 2024 17:26:17 +0000
Message-ID: <337055.patch.1b92a4b9e9b8@nixpkgs.nixlore.dev>
In-Reply-To: <337055@nixpkgs.nixlore.dev>
References: <337055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337055/commits/1b92a4b9e9b8994178892ff79dda8be9befc52c3
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This backs out commit 7d37cb86ad40448057e1f05b0e6ee88c47753f20.
---
 pkgs/tools/misc/bat-extras/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/tools/misc/bat-extras/default.nix b/pkgs/tools/misc/bat-extras/default.nix
index 00ef24a19e43..1c3a805367f2 100644
--- a/pkgs/tools/misc/bat-extras/default.nix
+++ b/pkgs/tools/misc/bat-extras/default.nix
@@ -68,11 +68,6 @@ let
         echo "Couldn't find any library test suites"
         exit 1
       }
-
-      # Skip the batdiff test because it's broken
-      # https://github.com/eth-p/bat-extras/issues/126
-      sed -i '/test:version/a skip "batdiff test is broken."' test/suite/batdiff.sh
-
       ./test.sh --compiled $(printf -- "--suite %q\n" "''${!test_suites[@]}")
       runHook postCheck
     '';
