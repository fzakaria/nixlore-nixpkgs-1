From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commafeed: 7.4.1 -> 7.6.2 (#599393)
Date: Fri, 11 Dec 2026 17:34:51 +0000
Message-ID: <600926.patch.ed8819af8f1c@nixpkgs.nixlore.dev>
In-Reply-To: <600926@nixpkgs.nixlore.dev>
References: <600926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600926/commits/ed8819af8f1c8c2d1fc51d5c9587c192cdcdecec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit cdfc5b19c96aa71ae603d02d251e278c60e1a42f)
---
 pkgs/by-name/co/commafeed/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/commafeed/package.nix b/pkgs/by-name/co/commafeed/package.nix
index 2c612dc46847..48496462bc1e 100644
--- a/pkgs/by-name/co/commafeed/package.nix
+++ b/pkgs/by-name/co/commafeed/package.nix
@@ -13,13 +13,13 @@
   nix-update-script,
 }:
 let
-  version = "7.4.1";
+  version = "7.6.2";
 
   src = fetchFromGitHub {
     owner = "Athou";
     repo = "commafeed";
     tag = version;
-    hash = "sha256-r0JQ07Aa8TPclBEOznCEuH6QvvVbgdIO5GWIwPFv0Hs=";
+    hash = "sha256-H4VVEGOUWaxAtki0dYYfszfLNUpdy8NMRDxFLYFDlCc=";
   };
 
   frontend = buildNpmPackage {
@@ -29,10 +29,12 @@ let
 
     sourceRoot = "${src.name}/commafeed-client";
 
-    npmDepsHash = "sha256-CHb84GlbbUq7hH8SbfC4eN2a90Xuc1RUsVSf4lMVSss=";
+    npmDepsHash = "sha256-Zr9d5VmVL8k3VyonBxEa7a8C2o8G6L+Pu1ZeICAd0vo=";
 
     nativeBuildInputs = [ biome ];
 
+    env.BIOME_BINARY = lib.getExe biome;
+
     installPhase = ''
       runHook preInstall
 
@@ -55,7 +57,7 @@ maven.buildMavenPackage {
 
   pname = "commafeed";
 
-  mvnHash = "sha256-HxQaFyRngXYq9WaPCSgeTiuAcxwSuZS/9o3HLrDaIsg=";
+  mvnHash = "sha256-j9OMYq6GPZ/A0XSR4CIGXkkOGIUTCcOrcmnQWdX0CIw=";
   mvnJdk = jdk25;
 
   mvnParameters = lib.escapeShellArgs [
