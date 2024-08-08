From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] darwin.shell_cmds: restore missing /bin/[
Date: Thu, 08 Aug 2024 00:27:23 +0000
Message-ID: <333118.patch.cea7e9176d20@nixpkgs.nixlore.dev>
In-Reply-To: <333118@nixpkgs.nixlore.dev>
References: <333118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333118/commits/cea7e9176d2015ad5c7655c689adbfd84d751056
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously did not work because it is expects $out/bin/test, but we
hadn’t moved it from $out/usr/bin/test yet. To do this, just make the
install-files script not consider $out/usr/* at all, and move the files
before running it.
---
 .../darwin/apple-source-releases/shell_cmds/default.nix      | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/shell_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/shell_cmds/default.nix
index 4c25d8a189f5..a5c37c6baee4 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/shell_cmds/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/shell_cmds/default.nix
@@ -20,8 +20,8 @@ appleDerivation {
     # disable w, test install
     # get rid of permission stuff
     substituteInPlace xcodescripts/install-files.sh \
+      --replace-fail '/usr/' '/' \
       --replace-fail 'ln -f "$BINDIR/w" "$BINDIR/uptime"' "" \
-      --replace-fail 'ln -f "$DSTROOT/bin/test" "$DSTROOT/bin/["' "" \
       --replace-fail "-o root -g wheel -m 0755" "" \
       --replace-fail "-o root -g wheel -m 0644" ""
   '';
@@ -34,11 +34,12 @@ appleDerivation {
       fi
     done
 
+    mv $out/usr/* $out
+
     export DSTROOT=$out
     export SRCROOT=$PWD
     . xcodescripts/install-files.sh
 
-    mv $out/usr/* $out
     mv $out/private/etc $out
     rmdir $out/usr $out/private
   '';
