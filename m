From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lexical: 0.7.1 -> 0.7.2
Date: Fri, 27 Dec 2024 07:37:09 +0000
Message-ID: <368500.patch.48dd482bcc07@nixpkgs.nixlore.dev>
In-Reply-To: <368500@nixpkgs.nixlore.dev>
References: <368500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368500/commits/48dd482bcc076b35adcaddafe1082a54bc7946b4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lexical-lsp/lexical/compare/refs/tags/v0.7.1...v0.7.2

Changelog: https://github.com/lexical-lsp/lexical/releases/tag/v0.7.2
---
 pkgs/by-name/le/lexical/package.nix | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/le/lexical/package.nix b/pkgs/by-name/le/lexical/package.nix
index 3edf7e224b73..e89199f6e416 100644
--- a/pkgs/by-name/le/lexical/package.nix
+++ b/pkgs/by-name/le/lexical/package.nix
@@ -4,25 +4,24 @@
   fetchFromGitHub,
   elixir,
   nix-update-script,
-  testers,
-  lexical,
+  versionCheckHook,
 }:
 
 beamPackages.mixRelease rec {
   pname = "lexical";
-  version = "0.7.1";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "lexical-lsp";
     repo = "lexical";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-YKp1IOBIt6StYpVZyTj3BMZM/+6Bp+galbFpuBKYeOM=";
+    tag = "v${version}";
+    hash = "sha256-mgchXc46sMN1UcgyO8uWusl2bEJr/5PqfwJ2c6j6SoI=";
   };
 
   mixFodDeps = beamPackages.fetchMixDeps {
     inherit pname version src;
 
-    hash = "sha256-myxmQM46TELDu9wpr82qxqH4s/YR9t0gdAfGOm0Dw1k=";
+    hash = "sha256-Ee8RbLkb7jkdK91G4TAUIlPthBP5OyeynHJGg87UvBI=";
   };
 
   installPhase = ''
@@ -34,14 +33,24 @@ beamPackages.mixRelease rec {
   '';
 
   postInstall = ''
-    substituteInPlace "$out/bin/start_lexical.sh" --replace 'elixir_command=' 'elixir_command="${elixir}/bin/"'
+    substituteInPlace "$out/bin/start_lexical.sh" \
+      --replace-fail 'elixir_command=' 'elixir_command="${elixir}/bin/"'
+
     mv "$out/bin" "$out/libexec"
-    makeWrapper "$out/libexec/start_lexical.sh" "$out/bin/lexical" --set RELEASE_COOKIE lexical
+    makeWrapper "$out/libexec/start_lexical.sh" "$out/bin/lexical" \
+      --set RELEASE_COOKIE lexical
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  __darwinAllowLocalNetworking = true;
+
   passthru = {
     updateScript = nix-update-script { };
-    tests.version = testers.testVersion { package = lexical; };
   };
 
   meta = {
