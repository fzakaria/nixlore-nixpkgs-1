From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] javaPackages.compiler.adoptopenjdk: all attrsets evaluate, so remove __attrsFailEvaluation
Date: Thu, 04 Jul 2024 21:29:24 +0000
Message-ID: <324680.patch.a6e78a2fa449@nixpkgs.nixlore.dev>
In-Reply-To: <324680@nixpkgs.nixlore.dev>
References: <324680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324680/commits/a6e78a2fa44975e9634fdacfa6edf9b71c0c48a2
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/java-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index 2d59c358863b..2cf3653d2aba 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -34,7 +34,6 @@ in {
         else package-darwin;
     in {
       inherit package-linux package-darwin;
-      __attrsFailEvaluation = true;
 
       jdk-hotspot = callPackage package.jdk-hotspot {};
       jre-hotspot = callPackage package.jre-hotspot {};
