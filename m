From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] singularity-tools: fix singularity run with bashInteractive
Date: Mon, 05 Aug 2024 09:13:53 +0000
Message-ID: <332437.patch.c2fa248bca53@nixpkgs.nixlore.dev>
In-Reply-To: <332437@nixpkgs.nixlore.dev>
References: <332437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332437/commits/c2fa248bca5348bc535791507b92c11541d886a5
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/singularity-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
index a1af873186b1..bc399e388786 100644
--- a/pkgs/build-support/singularity-tools/default.nix
+++ b/pkgs/build-support/singularity-tools/default.nix
@@ -10,7 +10,7 @@
   e2fsprogs,
   util-linux,
   # Build inputs
-  bash,
+  bashInteractive,
   runtimeShell,
   singularity,
   storeDir ? builtins.storeDir,
@@ -105,7 +105,7 @@ rec {
 
             # Create runScript and link shell
             if [ ! -e bin/sh ]; then
-              ln -s ${runtimeShell} bin/sh
+              ln -s ${lib.getExe bashInteractive} bin/sh
             fi
             mkdir -p .singularity.d
             ln -s ${runScriptFile} .singularity.d/runscript
