From: "creator54" <hi.creator54@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jmeter: Fix white screen on launching jmeter gui
Date: Thu, 25 Jan 2024 08:57:50 +0000
Message-ID: <283713.patch.5a2c8a045b3b@nixpkgs.nixlore.dev>
In-Reply-To: <283713@nixpkgs.nixlore.dev>
References: <283713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283713/commits/5a2c8a045b3b9876e245b2a1daf9bf357f5016d8
X-GitHub-Login: Creator54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/jmeter/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/jmeter/default.nix b/pkgs/applications/networking/jmeter/default.nix
index 2b0627451e31..8316fbe870d7 100644
--- a/pkgs/applications/networking/jmeter/default.nix
+++ b/pkgs/applications/networking/jmeter/default.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
 
     wrapProgram $out/bin/jmeter --set JAVA_HOME "${jre}"
     wrapProgram $out/bin/jmeter.sh --set JAVA_HOME "${jre}"
+    wrapProgram $out/bin/jmeter --set _JAVA_AWT_WM_NONREPARENTING=1
   '';
 
   doInstallCheck = false; #NoClassDefFoundError: org/apache/logging/log4j/Level for tests
