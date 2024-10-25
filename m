From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] javaPackages.openjdk{8,11,17}-bootstrap: fix eval on Darwin
Date: Fri, 25 Oct 2024 12:34:23 +0000
Message-ID: <351160.patch.0f3ba89b2a3b@nixpkgs.nixlore.dev>
In-Reply-To: <351160@nixpkgs.nixlore.dev>
References: <351160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351160/commits/0f3ba89b2a3b306f9a8a4ae68a0364af62eb1c06
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/java-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index bef177372945..020d505d9825 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -31,9 +31,9 @@ with pkgs;
     openjdk23 = mkOpenjdk "23" ../development/compilers/zulu/23.nix;
 
     # Legacy aliases
-    openjdk8-bootstrap = openjdk8.jdk-bootstrap;
-    openjdk11-bootstrap = openjdk11.jdk-bootstrap;
-    openjdk17-bootstrap = openjdk17.jdk-bootstrap;
+    openjdk8-bootstrap = temurin-bin.jdk-8;
+    openjdk11-bootstrap = temurin-bin.jdk-11;
+    openjdk17-bootstrap = temurin-bin.jdk-17;
 
     temurin-bin = recurseIntoAttrs (callPackage (
       if stdenv.hostPlatform.isLinux
