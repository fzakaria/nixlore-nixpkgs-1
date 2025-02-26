From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] opencloud-idp-web: init at 1.1.0
Date: Wed, 26 Feb 2025 01:41:35 +0000
Message-ID: <385145.patch.859d7ce878e6@nixpkgs.nixlore.dev>
In-Reply-To: <385145@nixpkgs.nixlore.dev>
References: <385145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385145/commits/859d7ce878e6abf0b38db9c31e72afb3fc3f19a8
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/op/opencloud/idp-web.nix | 61 +++++++++++++++++++++++++++
 pkgs/by-name/op/opencloud/package.nix |  3 +-
 2 files changed, 63 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/op/opencloud/idp-web.nix

diff --git a/pkgs/by-name/op/opencloud/idp-web.nix b/pkgs/by-name/op/opencloud/idp-web.nix
new file mode 100644
index 000000000000..36f0e278d591
--- /dev/null
+++ b/pkgs/by-name/op/opencloud/idp-web.nix
@@ -0,0 +1,61 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchFromGitHub,
+  pnpm_10,
+  nodejs,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "opencloud-idp-web";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "opencloud-eu";
+    repo = "opencloud";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Nw2R+CdtsI9S0f7Xif9Ea5zOM5ZS5HzPUAMFBlHrJhA=";
+  };
+
+  pnpmRoot = "services/idp";
+
+  pnpmDeps = pnpm_10.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pnpmRoot}";
+    hash = "sha256-q0s6+79ogttyvT3R4se8Ec6dRDWNU1E6ChLfy0hbLbE=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_10.configHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    cd $pnpmRoot
+    pnpm build
+    mkdir -p assets/identifier/static
+    cp -v src/images/favicon.ico assets/identifier/static/favicon.ico
+    cp -v src/images/icon-lilac.svg assets/identifier/static/icon-lilac.svg
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir $out
+    cp -r assets $out
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OpenCloud - IDP Web UI";
+    homepage = "https://github.com/opencloud-eu/opencloud";
+    changelog = "https://github.com/opencloud-eu/opencloud/blob/v${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ christoph-heiss ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/op/opencloud/package.nix b/pkgs/by-name/op/opencloud/package.nix
index dd2afc94b7b4..670c178b2593 100644
--- a/pkgs/by-name/op/opencloud/package.nix
+++ b/pkgs/by-name/op/opencloud/package.nix
@@ -27,6 +27,7 @@ let
   );
 
   web = callPackage ./web.nix { };
+  idp-web = callPackage ./idp-web.nix { };
 
   version = "1.1.0";
 in
@@ -99,7 +100,7 @@ buildGoModule {
   excludedPackages = [ "tests/*" ];
 
   passthru = {
-    inherit web;
+    inherit web idp-web;
     tests = { inherit (nixosTests) opencloud; };
     updateScript = nix-update-script { };
   };
