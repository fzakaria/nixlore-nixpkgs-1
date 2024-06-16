From: "Jason Odoom" <jasonodoom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Replace checkPhase with preCheck
Date: Sun, 16 Jun 2024 04:49:48 +0000
Message-ID: <320189.patch.0c9bad7f0971@nixpkgs.nixlore.dev>
In-Reply-To: <320189@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189/commits/0c9bad7f0971f38256b37b4eb7ea29474d6049e4
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/dmt-core/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dmt-core/default.nix b/pkgs/development/python-modules/dmt-core/default.nix
index 990f2517548c..d3329c0a1503 100644
--- a/pkgs/development/python-modules/dmt-core/default.nix
+++ b/pkgs/development/python-modules/dmt-core/default.nix
@@ -62,7 +62,7 @@ buildPythonPackage rec {
 
   LD_LIBRARY_PATH = "${stdenv.cc.cc.lib}/lib/";
 
-  checkPhase = ''
+  preCheck = ''
     export XDG_CONFIG_HOME=$PWD/config
     mkdir -p $XDG_CONFIG_HOME/DMT
     touch $XDG_CONFIG_HOME/DMT/DMT_config.yaml
