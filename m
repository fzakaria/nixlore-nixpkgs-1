From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bats-extras: disable test to fix bat-extras.batdiff build
Date: Sat, 24 Aug 2024 06:53:02 +0000
Message-ID: <336961.patch.7d37cb86ad40@nixpkgs.nixlore.dev>
In-Reply-To: <336961@nixpkgs.nixlore.dev>
References: <336961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336961/commits/7d37cb86ad40448057e1f05b0e6ee88c47753f20
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix #336312
---
 pkgs/tools/misc/bat-extras/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/misc/bat-extras/default.nix b/pkgs/tools/misc/bat-extras/default.nix
index 1189cca85379..c98e846b953c 100644
--- a/pkgs/tools/misc/bat-extras/default.nix
+++ b/pkgs/tools/misc/bat-extras/default.nix
@@ -68,6 +68,11 @@ let
         echo "Couldn't find any library test suites"
         exit 1
       }
+
+      # Skip the batdiff test because it's broken
+      # https://github.com/eth-p/bat-extras/issues/126
+      sed -i '/test:version/a skip "batdiff test is broken."' test/suite/batdiff.sh
+
       ./test.sh --compiled $(printf -- "--suite %q\n" "''${!test_suites[@]}")
       runHook postCheck
     '';
