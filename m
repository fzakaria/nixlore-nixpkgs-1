From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] maven.buildMavenPackage: overwrite jdk version used to download dependencies without rebuilding maven itself
Date: Fri, 12 Jul 2024 14:21:23 +0000
Message-ID: <326566.patch.ab554a96a01e@nixpkgs.nixlore.dev>
In-Reply-To: <326566@nixpkgs.nixlore.dev>
References: <326566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326566/commits/ab554a96a01e6aaaf90f1c36067d60ed2c978a2c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maven/build-maven-package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
index f9ff54696dfe..b398d7ffe83a 100644
--- a/pkgs/by-name/ma/maven/build-maven-package.nix
+++ b/pkgs/by-name/ma/maven/build-maven-package.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, jdk
 , maven
 }:
 
@@ -10,6 +11,7 @@
 , patches ? [ ]
 , pname
 , version
+, mvnJdk ? jdk
 , mvnHash ? ""
 , mvnFetchExtraArgs ? { }
 , mvnDepsParameters ? ""
@@ -32,6 +34,8 @@ let
       maven
     ] ++ args.nativeBuildInputs or [ ];
 
+    JAVA_HOME = mvnJdk;
+
     buildPhase = ''
       runHook preBuild
     '' + lib.optionalString buildOffline ''
