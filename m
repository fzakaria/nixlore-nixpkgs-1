From: "jgoux" <hi@jgoux.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] add note
Date: Sat, 28 Oct 2023 08:51:45 +0000
Message-ID: <263922.patch.206b76c931f6@nixpkgs.nixlore.dev>
In-Reply-To: <263922@nixpkgs.nixlore.dev>
References: <263922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263922/commits/206b76c931f69bb14606c2363a43a90119f2300f
X-GitHub-Login: jgoux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/infisical/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/tools/infisical/default.nix b/pkgs/development/tools/infisical/default.nix
index 0ebd19937d54..5c4b4ca9e3e4 100644
--- a/pkgs/development/tools/infisical/default.nix
+++ b/pkgs/development/tools/infisical/default.nix
@@ -1,5 +1,15 @@
 { stdenv, lib, fetchurl, testers, infisical, installShellFiles }:
 
+# this expression is mostly automated, and you are STRONGLY
+# RECOMMENDED to use to nix-update for updating this expression when new
+# releases come out, which runs the sibling `update.sh` script.
+#
+# from the root of the nixpkgs git repository, run:
+#
+#    nix-shell maintainers/scripts/update.nix \
+#      --argstr commit true \
+#      --argstr package infisical
+
 let
   # build hashes, which correspond to the hashes of the precompiled binaries procured by GitHub Actions.
   buildHashes = builtins.fromJSON (builtins.readFile ./hashes.json);
