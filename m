From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] temurin-bin: add 25ea package
Date: Fri, 27 Dec 2024 17:57:31 +0000
Message-ID: <368598.patch.60e41c7cae77@nixpkgs.nixlore.dev>
In-Reply-To: <368598@nixpkgs.nixlore.dev>
References: <368598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368598/commits/60e41c7cae77b7d554818e87091edc50d7f85298
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/temurin-bin/jdk-darwin.nix | 3 +++
 pkgs/development/compilers/temurin-bin/jdk-linux.nix  | 3 +++
 pkgs/top-level/all-packages.nix                       | 3 +++
 3 files changed, 9 insertions(+)

diff --git a/pkgs/development/compilers/temurin-bin/jdk-darwin.nix b/pkgs/development/compilers/temurin-bin/jdk-darwin.nix
index e9509c847fa6..d0611132e91c 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-darwin.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-darwin.nix
@@ -24,4 +24,7 @@ in
 
   jdk-24 = common { sourcePerArch = sources.jdk.openjdk24; };
   jre-24 = common { sourcePerArch = sources.jre.openjdk24; };
+
+  jdk-25ea = common { sourcePerArch = sources.jdk.openjdk25; };
+  jre-25ea = common { sourcePerArch = sources.jre.openjdk25; };
 }
diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux.nix b/pkgs/development/compilers/temurin-bin/jdk-linux.nix
index f66f3f6c705a..aa1ddf069a0d 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-linux.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-linux.nix
@@ -29,4 +29,7 @@ in
 
   jdk-24 = common { sourcePerArch = sources.jdk.openjdk24; };
   jre-24 = common { sourcePerArch = sources.jre.openjdk24; };
+
+  jdk-25ea = common { sourcePerArch = sources.jdk.openjdk25; };
+  jre-25ea = common { sourcePerArch = sources.jre.openjdk25; };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77c0304e4387..e9403359671c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4908,6 +4908,9 @@ with pkgs;
 
   ### DEVELOPMENT / COMPILERS
 
+  temurin-bin-25ea = javaPackages.compiler.temurin-bin.jdk-25ea;
+  temurin-jre-bin-25ea = javaPackages.compiler.temurin-bin.jre-25ea;
+
   temurin-bin-24 = javaPackages.compiler.temurin-bin.jdk-24;
   temurin-jre-bin-24 = javaPackages.compiler.temurin-bin.jre-24;
 
