From: "hitsmaxft" <mfthits@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] initial commit
Date: Sun, 31 Dec 2023 12:30:25 +0000
Message-ID: <277907.patch.84589ddf8d3b@nixpkgs.nixlore.dev>
In-Reply-To: <277907@nixpkgs.nixlore.dev>
References: <277907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277907/commits/84589ddf8d3bf2f37bb1956d766c8c0c70518589
X-GitHub-Login: hitsmaxft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/java/arthas/builder.sh  | 7 +------
 pkgs/development/tools/java/arthas/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/java/arthas/builder.sh b/pkgs/development/tools/java/arthas/builder.sh
index a160d9aaf43e..b2a59c39e75c 100644
--- a/pkgs/development/tools/java/arthas/builder.sh
+++ b/pkgs/development/tools/java/arthas/builder.sh
@@ -18,16 +18,11 @@ unpackPhase
 mkdir -p $out/arthas
 
 
-echo "binPath: ${binPATH}"
-
-echo $src
-ls -alh $src
-
 cp -r $src/* $out/arthas
 
 export baseDir="$out/arthas"
 
-makeWrapper $baseDir/as.sh $out/bin/as --set-default JAVA_HOME "$jdk" 
+makeWrapper $baseDir/as.sh $out/bin/as --set-default JAVA_HOME "$jdk"
 
 makeWrapper $baseDir/as.sh $out/bin/arthas --set-default JAVA_HOME "$jdk"
 
diff --git a/pkgs/development/tools/java/arthas/default.nix b/pkgs/development/tools/java/arthas/default.nix
index fba2b22030b1..7d6a4def82e7 100644
--- a/pkgs/development/tools/java/arthas/default.nix
+++ b/pkgs/development/tools/java/arthas/default.nix
@@ -50,8 +50,8 @@ stdenv.mkDerivation rec {
   meta = with lib; {
       description = "Java Diagnostic Tool,Arthas allows developers to troubleshoot production issues for Java applications without modifying code or restarting servers.";
       homepage = "https://arthas.aliyun.com/";
-      license = licenses.apache;
-      platforms = platforms.mesaPlatforms;
+      license = licenses.asl20;
+      platforms = platforms.all;
       maintainers = with maintainers; [ hitsmaxft ];
   };
   }
