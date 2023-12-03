From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] lib/tests/release.nix: add temporary hook to <nixpkgs/ct>
Date: Sun, 03 Dec 2023 06:14:04 +0000
Message-ID: <271819.patch.80b3ee08dee1@nixpkgs.nixlore.dev>
In-Reply-To: <271819@nixpkgs.nixlore.dev>
References: <271819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271819/commits/80b3ee08dee10fd7c7cb52c53db5f00a4ec0be79
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg is out-of-repo and has a much smaller (and therefore less
responsive) committer team.

Since it takes a long time to get them to merge and redeploy, this
commit adds a TEMPORARY call from lib/tests/release.nix to the
top-level ct entry point.

This commit should be reverted as soon as ofborg merges and deploys
the following PR, which will cause it to invoke the entry point
directly:

  https://github.com/NixOS/nixpkgs/pull/269356
---
 lib/tests/release.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index 843180490bb2..218e9056004b 100644
--- a/lib/tests/release.nix
+++ b/lib/tests/release.nix
@@ -67,5 +67,18 @@ let
 in
   pkgs.symlinkJoin {
     name = "nixpkgs-lib-tests";
-    paths = map testWithNix nixVersions;
+    paths = map testWithNix nixVersions ++
+
+      #
+      # TEMPORARY MIGRATION MECHANISM
+      #
+      # This comment and the expression which follows it should be
+      # removed once the following PR has merged to ofborg and been
+      # deployed:
+      #
+      #   https://github.com/NixOS/ofborg/pull/660
+      #
+      [(import ../../pkgs/test/release {})]
+    ;
+
   }
