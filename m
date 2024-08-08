From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darwin.shell_cmds: prefer --replace-fail
Date: Thu, 08 Aug 2024 00:27:22 +0000
Message-ID: <333118.patch.4957634d38d8@nixpkgs.nixlore.dev>
In-Reply-To: <333118@nixpkgs.nixlore.dev>
References: <333118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333118/commits/4957634d38d8880ae1fb6f05b1a33c06c131e36d
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apple-source-releases/shell_cmds/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/shell_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/shell_cmds/default.nix
index a8352285c78e..4c25d8a189f5 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/shell_cmds/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/shell_cmds/default.nix
@@ -12,18 +12,18 @@ appleDerivation {
     # - w (Undefined symbol '_res_9_init')
     # - expr
     substituteInPlace shell_cmds.xcodeproj/project.pbxproj \
-      --replace "FCBA168714A146D000AA698B /* PBXTargetDependency */," "" \
-      --replace "FCBA165914A146D000AA698B /* PBXTargetDependency */," "" \
-      --replace "FCBA169514A146D000AA698B /* PBXTargetDependency */," "" \
-      --replace "FCBA165514A146D000AA698B /* PBXTargetDependency */," ""
+      --replace-fail "FCBA168714A146D000AA698B /* PBXTargetDependency */," "" \
+      --replace-fail "FCBA165914A146D000AA698B /* PBXTargetDependency */," "" \
+      --replace-fail "FCBA169514A146D000AA698B /* PBXTargetDependency */," "" \
+      --replace-fail "FCBA165514A146D000AA698B /* PBXTargetDependency */," ""
 
     # disable w, test install
     # get rid of permission stuff
     substituteInPlace xcodescripts/install-files.sh \
-      --replace 'ln -f "$BINDIR/w" "$BINDIR/uptime"' "" \
-      --replace 'ln -f "$DSTROOT/bin/test" "$DSTROOT/bin/["' "" \
-      --replace "-o root -g wheel -m 0755" "" \
-      --replace "-o root -g wheel -m 0644" ""
+      --replace-fail 'ln -f "$BINDIR/w" "$BINDIR/uptime"' "" \
+      --replace-fail 'ln -f "$DSTROOT/bin/test" "$DSTROOT/bin/["' "" \
+      --replace-fail "-o root -g wheel -m 0755" "" \
+      --replace-fail "-o root -g wheel -m 0644" ""
   '';
 
   # temporary install phase until xcodebuild has "install" support
