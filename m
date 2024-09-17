From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] test/release: do not add `.git` to the store
Date: Tue, 17 Sep 2024 09:52:47 +0000
Message-ID: <342498.patch.423da96e7549@nixpkgs.nixlore.dev>
In-Reply-To: <342498@nixpkgs.nixlore.dev>
References: <342498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342498/commits/423da96e75493535014d9ade301b0102b22d45d1
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is slow, and currently takes 5 GiB of extra space on every invocation.
---
 pkgs/test/release/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/test/release/default.nix b/pkgs/test/release/default.nix
index 3427b28d5370..19ff08b6f9a1 100644
--- a/pkgs/test/release/default.nix
+++ b/pkgs/test/release/default.nix
@@ -19,13 +19,13 @@ pkgs.runCommand "all-attrs-eval-under-tryEval" {
   src = with lib.fileset; toSource {
     root = pkgs-path;
     fileset = unions [
-      ./default.nix
-      ./doc
-      ./lib
-      ./maintainers
-      ./nixos
-      ./pkgs
-      ./.version
+      ../../../default.nix
+      ../../../doc
+      ../../../lib
+      ../../../maintainers
+      ../../../nixos
+      ../../../pkgs
+      ../../../.version
     ];
   };
 }
