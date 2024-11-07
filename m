From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gradle-completion: fix finding by nixpkgs-hammering
Date: Thu, 07 Nov 2024 05:57:30 +0000
Message-ID: <354145.patch.5c0fef8f1374@nixpkgs.nixlore.dev>
In-Reply-To: <354145@nixpkgs.nixlore.dev>
References: <354145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354145/commits/5c0fef8f1374b6357fbdb8119a568b85d5ffa5b8
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* use `installShellFiles` to avoid reinventing the wheel
* use stdenvNoCC.mkDerivation to avoid pulling in a compiler
* use `finalAttrs`
* remove `with lib;` in `meta`
---
 pkgs/by-name/gr/gradle-completion/package.nix | 26 ++++++++++++-------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gr/gradle-completion/package.nix b/pkgs/by-name/gr/gradle-completion/package.nix
index e8a78492859f..f43f7c2c847d 100644
--- a/pkgs/by-name/gr/gradle-completion/package.nix
+++ b/pkgs/by-name/gr/gradle-completion/package.nix
@@ -1,20 +1,25 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
+  installShellFiles,
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gradle-completion";
   version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "gradle";
     repo = "gradle-completion";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "15b0692i3h8h7b95465b2aw9qf5qjmjag5n62347l8yl7zbhv3l2";
   };
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   strictDeps = true;
 
   # we just move two files into $out,
@@ -22,20 +27,21 @@ stdenv.mkDerivation rec {
   preferLocalBuild = true;
 
   dontBuild = true;
+
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out
-    install -Dm0644 ./_gradle $out/share/zsh/site-functions/_gradle
-    install -Dm0644 ./gradle-completion.bash $out/share/bash-completion/completions/gradle
+    installShellCompletion --name gradle \
+      --bash gradle-completion.bash \
+      --zsh _gradle
 
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Gradle tab completion for bash and zsh";
     homepage = "https://github.com/gradle/gradle-completion";
-    license = licenses.mit;
-    maintainers = [ ] ++ teams.java.members;
+    license = lib.licenses.mit;
+    maintainers = [ ] ++ lib.teams.java.members;
   };
-}
+})
