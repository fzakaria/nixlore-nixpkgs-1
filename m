From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openbsd.shutdown: Set paths for halt, reboot, wall
Date: Wed, 12 Feb 2025 19:55:05 +0000
Message-ID: <381531.patch.cd0f06370251@nixpkgs.nixlore.dev>
In-Reply-To: <381531@nixpkgs.nixlore.dev>
References: <381531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381531/commits/cd0f0637025118e47c9b2db9eb6eb765c23a2372
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix b/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix
index 15c602455866..7dd7125a8823 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix
@@ -1,8 +1,17 @@
-{ mkDerivation }:
+{
+  mkDerivation,
+  reboot,
+  wall,
+}:
 mkDerivation {
   path = "sbin/shutdown";
 
-  preBuild = ''
-    sed -i 's/4550/0550/' Makefile
+  postPatch = ''
+    sed -i 's/4550/0550/' $BSDSRCDIR/sbin/shutdown/Makefile
+
+    substituteInPlace $BSDSRCDIR/sbin/shutdown/pathnames.h \
+      --replace-fail /sbin/halt ${reboot}/bin/halt \
+      --replace-fail /sbin/reboot ${reboot}/bin/reboot \
+      --replace-fail /usr/bin/wall ${wall}/bin/wall
   '';
 }
