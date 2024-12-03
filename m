From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nezha: 0.20.3 -> 1.9.5
Date: Tue, 03 Dec 2024 18:38:49 +0000
Message-ID: <361515.patch.91ea1cdcd1a1@nixpkgs.nixlore.dev>
In-Reply-To: <361515@nixpkgs.nixlore.dev>
References: <361515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361515/commits/91ea1cdcd1a1bab0b74972cf8a5b8ff6c9f49e18
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nezhahq/nezha/compare/refs/tags/v0.20.3...v1.9.5

BREAKING CHANGE: Incompatible Configuration Changes
- The upgrade includes significant architectural changes, resulting in a complete incompatibility with previous configurations.
- Users will need to reconfigure their setups as the old configuration is no longer supported.
- Please review the updated documentation for the new configuration format and features.

Docs: https://nezha.wiki
---
 pkgs/by-name/ne/nezha/package.nix | 103 ++++++++++++++++++++++++------
 1 file changed, 85 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ne/nezha/package.nix b/pkgs/by-name/ne/nezha/package.nix
index bd3ccd452275..920e2107c4d4 100644
--- a/pkgs/by-name/ne/nezha/package.nix
+++ b/pkgs/by-name/ne/nezha/package.nix
@@ -1,26 +1,83 @@
 {
   lib,
-  buildGoModule,
+  buildGo124Module,
   fetchFromGitHub,
+  go-swag,
   versionCheckHook,
   dbip-country-lite,
+  formats,
   nix-update-script,
+  nezha-theme-admin,
+  nezha-theme-user,
+  withThemes ? [ ],
 }:
 
-buildGoModule rec {
+let
   pname = "nezha";
-  version = "0.20.13";
+  version = "1.9.5";
+
+  frontendName = lib.removePrefix "nezha-theme-";
+
+  frontend-templates =
+    let
+      mkTemplate = theme: {
+        path = "${frontendName theme.pname}-dist";
+        name = frontendName theme.pname;
+        repository = theme.meta.homepage;
+        author = theme.src.owner;
+        version = theme.version;
+        isofficial = false;
+        isadmin = false;
+      };
+    in
+    (formats.yaml { }).generate "frontend-templates.yaml" (
+      [
+        (
+          mkTemplate nezha-theme-admin
+          // {
+            name = "OfficialAdmin";
+            isadmin = true;
+            isofficial = true;
+          }
+        )
+        (
+          mkTemplate nezha-theme-user
+          // {
+            name = "Official";
+            isofficial = true;
+          }
+        )
+      ]
+      ++ map mkTemplate withThemes
+    );
+in
+buildGo124Module {
+  inherit pname version;
 
   src = fetchFromGitHub {
-    owner = "naiba";
+    owner = "nezhahq";
     repo = "nezha";
     tag = "v${version}";
-    hash = "sha256-fJvL2cESQoiW93aj2RHPyZXvP8246Mf8hIRiP/DSRRY=";
+    hash = "sha256-06x/M3Np8223ovMVj1K6e7WyoI5+QZohEIHNs/9+bJ0=";
   };
 
-  postPatch = ''
-    cp ${dbip-country-lite.mmdb} pkg/geoip/geoip.db
-  '';
+  proxyVendor = true;
+
+  prePatch =
+    ''
+      rm -rf cmd/dashboard/*-dist
+
+      cp ${frontend-templates} service/singleton/frontend-templates.yaml
+    ''
+    + lib.concatStringsSep "\n" (
+      map (theme: "cp -r ${theme} cmd/dashboard/${frontendName theme.pname}-dist") (
+        [
+          nezha-theme-admin
+          nezha-theme-user
+        ]
+        ++ withThemes
+      )
+    );
 
   patches = [
     # Nezha originally used ipinfo.mmdb to provide geoip query feature.
@@ -29,12 +86,22 @@ buildGoModule rec {
     ./dbip.patch
   ];
 
-  vendorHash = "sha256-SYefkgc0CsAEdkL7rxu9fpz7dpBnx1LwabIadUeOKco=";
+  postPatch = ''
+    cp ${dbip-country-lite.mmdb} pkg/geoip/geoip.db
+  '';
+
+  nativeBuildInputs = [ go-swag ];
+
+  # Generate code for Swagger documentation endpoints (see cmd/dashboard/docs).
+  preBuild = ''
+    GOROOT=''${GOROOT-$(go env GOROOT)} swag init --pd -d . -g ./cmd/dashboard/main.go -o ./cmd/dashboard/docs --parseGoList=false
+  '';
+
+  vendorHash = "sha256-q9/P6xSoGtMExhdwl5UuyvXTAaI+mD7MfIAidRz0rxw=";
 
   ldflags = [
     "-s"
-    "-w"
-    "-X github.com/naiba/nezha/service/singleton.Version=${version}"
+    "-X github.com/nezhahq/nezha/service/singleton.Version=${version}"
   ];
 
   checkFlags = "-skip=^TestSplitDomainSOA$";
@@ -43,18 +110,18 @@ buildGoModule rec {
     mv $out/bin/dashboard $out/bin/nezha
   '';
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  versionCheckProgramArg = [ "--version" ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "-v" ];
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Self-hosted, lightweight server and website monitoring and O&M tool";
-    homepage = "https://github.com/naiba/nezha";
-    changelog = "https://github.com/naiba/nezha/releases/tag/v${version}";
+    homepage = "https://github.com/nezhahq/nezha";
+    changelog = "https://github.com/nezhahq/nezha/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ moraxyc ];
     mainProgram = "nezha";
