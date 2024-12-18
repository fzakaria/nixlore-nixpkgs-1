From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nncp: recursively merge configurations
Date: Wed, 18 Dec 2024 12:30:27 +0000
Message-ID: <366135.patch.397da54d2e26@nixpkgs.nixlore.dev>
In-Reply-To: <366135@nixpkgs.nixlore.dev>
References: <366135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366135/commits/397da54d2e266e635c8d2737f1b8d652bbf2b041
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of 50bbfb5788f82535cdd5046cf1aa7c9da588a258
---
 nixos/modules/programs/nncp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/nncp.nix b/nixos/modules/programs/nncp.nix
index edc484aebe7f..dfb4499a615f 100644
--- a/nixos/modules/programs/nncp.nix
+++ b/nixos/modules/programs/nncp.nix
@@ -84,7 +84,7 @@ in
         for f in ${jsonCfgFile} ${builtins.toString config.programs.nncp.secrets}
         do
           ${lib.getExe pkgs.hjson-go} -c <"$f"
-        done |${lib.getExe pkgs.jq} --slurp add >${nncpCfgFile}
+        done |${lib.getExe pkgs.jq} --slurp 'reduce .[] as $x ({}; . * $x)' >${nncpCfgFile}
         chgrp ${programCfg.group} ${nncpCfgFile}
       '';
     };
