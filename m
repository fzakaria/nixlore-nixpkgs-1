From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] opencloud-web: init at 2.0.0
Date: Wed, 26 Feb 2025 01:41:34 +0000
Message-ID: <385145.patch.14bb4cc5a860@nixpkgs.nixlore.dev>
In-Reply-To: <385145@nixpkgs.nixlore.dev>
References: <385145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385145/commits/14bb4cc5a8606dd80dee7a2dade96af42a667cb0
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/op/opencloud/package.nix |  4 ++
 pkgs/by-name/op/opencloud/web.nix     | 54 +++++++++++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/op/opencloud/web.nix

diff --git a/pkgs/by-name/op/opencloud/package.nix b/pkgs/by-name/op/opencloud/package.nix
index 1cf79abb4b3a..dd2afc94b7b4 100644
--- a/pkgs/by-name/op/opencloud/package.nix
+++ b/pkgs/by-name/op/opencloud/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  callPackage,
   buildGoModule,
   fetchFromGitHub,
   ncurses,
@@ -25,6 +26,8 @@ let
     }
   );
 
+  web = callPackage ./web.nix { };
+
   version = "1.1.0";
 in
 buildGoModule {
@@ -96,6 +99,7 @@ buildGoModule {
   excludedPackages = [ "tests/*" ];
 
   passthru = {
+    inherit web;
     tests = { inherit (nixosTests) opencloud; };
     updateScript = nix-update-script { };
   };
diff --git a/pkgs/by-name/op/opencloud/web.nix b/pkgs/by-name/op/opencloud/web.nix
new file mode 100644
index 000000000000..e96509a0a8e5
--- /dev/null
+++ b/pkgs/by-name/op/opencloud/web.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nodejs,
+  pnpm_10,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "opencloud-web";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "opencloud-eu";
+    repo = "web";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-A5TWyB07+XmB8ctQnim93+1P1TjBWGEI5ATODhZm3FY=";
+  };
+
+  pnpmDeps = pnpm_10.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-QiJDqFhZQIJAZyr18zHtMfJULOlPRYm1T3nL3OOHkk4=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_10.configHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    pnpm build
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir $out
+    cp -r dist/* $out
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Web UI for OpenCloud built with Vue.js and TypeScript";
+    homepage = "https://github.com/opencloud-eu/web";
+    changelog = "https://github.com/opencloud-eu/web/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ christoph-heiss ];
+    platforms = lib.platforms.all;
+  };
+})
