From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tkey-ssh-agent: add testVersion test
Date: Sat, 24 Aug 2024 04:12:07 +0000
Message-ID: <336939.patch.9a9bc42675e4@nixpkgs.nixlore.dev>
In-Reply-To: <336939@nixpkgs.nixlore.dev>
References: <336939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336939/commits/9a9bc42675e485b4112f6a22c1ab905828259ede
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkey-ssh-agent/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tk/tkey-ssh-agent/package.nix b/pkgs/by-name/tk/tkey-ssh-agent/package.nix
index 22084de6986b..99362f922532 100644
--- a/pkgs/by-name/tk/tkey-ssh-agent/package.nix
+++ b/pkgs/by-name/tk/tkey-ssh-agent/package.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, buildGoModule, gitUpdater }:
+{ lib, fetchFromGitHub, buildGoModule, gitUpdater, testers, tkey-ssh-agent }:
 
 buildGoModule rec {
   pname = "tkey-ssh-agent";
@@ -17,7 +17,14 @@ buildGoModule rec {
     "cmd/tkey-ssh-agent"
   ];
 
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+    tests = {
+      tkey-ssh-agent-version = testers.testVersion {
+        package = tkey-ssh-agent;
+      };
+    };
+  };
 
   meta = with lib; {
     description = "SSH Agent for TKey, the flexible open hardware/software USB security key";
