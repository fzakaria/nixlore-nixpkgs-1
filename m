From: "Saroj Mahato" <hi.creator54@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/jmeter/default.nix
Date: Thu, 25 Jan 2024 08:57:51 +0000
Message-ID: <283713.patch.0ddafe63ab98@nixpkgs.nixlore.dev>
In-Reply-To: <283713@nixpkgs.nixlore.dev>
References: <283713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283713/commits/0ddafe63ab98421df0d68480a38cb9a68b6bbeb1
X-GitHub-Login: Creator54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/applications/networking/jmeter/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/jmeter/default.nix b/pkgs/applications/networking/jmeter/default.nix
index 8316fbe870d7..4384c9b3237d 100644
--- a/pkgs/applications/networking/jmeter/default.nix
+++ b/pkgs/applications/networking/jmeter/default.nix
@@ -28,9 +28,11 @@ stdenv.mkDerivation rec {
         --prefix PATH : "${jre}/bin"
     done
 
-    wrapProgram $out/bin/jmeter --set JAVA_HOME "${jre}"
-    wrapProgram $out/bin/jmeter.sh --set JAVA_HOME "${jre}"
-    wrapProgram $out/bin/jmeter --set _JAVA_AWT_WM_NONREPARENTING=1
+    wrapProgram $out/bin/jmeter \
+      --set JAVA_HOME "${jre}" \
+      --set _JAVA_AWT_WM_NONREPARENTING=1
+    wrapProgram $out/bin/jmeter.sh \
+      --set JAVA_HOME "${jre}"
   '';
 
   doInstallCheck = false; #NoClassDefFoundError: org/apache/logging/log4j/Level for tests
