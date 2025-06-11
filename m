From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] anubis-xess: move into anubis package
Date: Wed, 11 Jun 2025 19:45:30 +0000
Message-ID: <415932.patch.dfedad0bb5d1@nixpkgs.nixlore.dev>
In-Reply-To: <415932@nixpkgs.nixlore.dev>
References: <415932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415932/commits/dfedad0bb5d1b467a9ab61bc44e90ef022de7ab6
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anubis-xess/package.nix | 35 -------------------------
 pkgs/by-name/an/anubis/package.nix      | 24 ++++++++++++++---
 2 files changed, 21 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/by-name/an/anubis-xess/package.nix

diff --git a/pkgs/by-name/an/anubis-xess/package.nix b/pkgs/by-name/an/anubis-xess/package.nix
deleted file mode 100644
index 8165cf1e0c37..000000000000
--- a/pkgs/by-name/an/anubis-xess/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ buildNpmPackage, anubis }:
-
-buildNpmPackage {
-  pname = "${anubis.pname}-xess";
-  inherit (anubis) version src;
-
-  npmDepsHash = "sha256-wI8XCUGq3aI20B++RAT3lc/nBrDMEmE9+810lewzXa0=";
-
-  buildPhase = ''
-    runHook preBuild
-
-    npx postcss ./xess/xess.css -o xess.min.css
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 xess.min.css $out/xess.min.css
-
-    runHook postInstall
-  '';
-
-  meta = anubis.meta // {
-    description = "Xess files for Anubis";
-    longDescription = ''
-      This package is consumed by the main `anubis` package to render the final
-      styling for the bot check page.
-
-      **It is not supposed to be used as a standalone package**, and it exists to
-      ensure Anubis' styling is override-able by downstreams.
-    '';
-  };
-}
diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
index 9e87ef250247..b5a4aa2ed4fd 100644
--- a/pkgs/by-name/an/anubis/package.nix
+++ b/pkgs/by-name/an/anubis/package.nix
@@ -4,8 +4,7 @@
   fetchFromGitHub,
   nixosTests,
   stdenv,
-
-  anubis-xess,
+  buildNpmPackage,
 
   esbuild,
   brotli,
@@ -31,6 +30,25 @@ buildGoModule (finalAttrs: {
     zstd
   ];
 
+  xess = buildNpmPackage {
+    pname = "anubis-xess";
+    inherit (finalAttrs) version src;
+
+    npmDepsHash = "sha256-wI8XCUGq3aI20B++RAT3lc/nBrDMEmE9+810lewzXa0=";
+
+    buildPhase = ''
+      runHook preBuild
+      npx postcss ./xess/xess.css -o xess.min.css
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      install -Dm644 xess.min.css $out/xess.min.css
+      runHook postInstall
+    '';
+  };
+
   subPackages = [ "cmd/anubis" ];
 
   ldflags = [
@@ -44,7 +62,7 @@ buildGoModule (finalAttrs: {
   '';
 
   preBuild = ''
-    go generate ./... && ./web/build.sh && cp -r ${anubis-xess}/xess.min.css ./xess
+    go generate ./... && ./web/build.sh && cp -r ${finalAttrs.xess}/xess.min.css ./xess
   '';
 
   preCheck = ''
