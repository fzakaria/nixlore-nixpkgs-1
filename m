From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] netlify-cli: Build site separately
Date: Thu, 22 Aug 2024 12:33:46 +0000
Message-ID: <336530.patch.c4b2344ee8be@nixpkgs.nixlore.dev>
In-Reply-To: <336530@nixpkgs.nixlore.dev>
References: <336530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336530/commits/c4b2344ee8be7496b41146126d07ed14251c98be
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/netlify-cli/default.nix | 22 +++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/web/netlify-cli/default.nix b/pkgs/development/web/netlify-cli/default.nix
index 49d0b0333543..a754f3c0ed7c 100644
--- a/pkgs/development/web/netlify-cli/default.nix
+++ b/pkgs/development/web/netlify-cli/default.nix
@@ -1,6 +1,6 @@
 { lib, buildNpmPackage, callPackage, esbuild_netlify, fetchFromGitHub, python3 }:
 
-buildNpmPackage rec {
+let
   pname = "netlify-cli";
   version = "15.9.0";
 
@@ -11,8 +11,28 @@ buildNpmPackage rec {
     hash = "sha256-cfQGzsZipp0HDPqVuW8QjGo23CckmOhD79r34GaY8eY=";
   };
 
+  site = buildNpmPackage {
+    pname = "${pname}-site";
+    inherit version src;
+    npmDepsHash = "sha256-H1FwmdL8Ba3QcAMg+AjERJwdzfFXMPTqC9zc394ujEw=";
+    postPatch = ''
+      cd site
+    '';
+    env.NODE_OPTIONS = "--openssl-legacy-provider";
+    npmBuildScript = "build:site";
+    installPhase = ''
+      runHook preInstall
+      cp -r . $out
+      runHook postInstall
+    '';
+  };
+in buildNpmPackage rec {
+  inherit pname version src;
+
   postPatch = ''
     substituteInPlace package.json --replace 'is-ci ||' 'true ||'
+    rm -rf site
+    ln -s ${site} site
   '';
 
   npmDepsHash = "sha256-cs37SFom2fR9yuGNmyZ5QATiE2P/WiBNyqF+54VdGDQ=";
