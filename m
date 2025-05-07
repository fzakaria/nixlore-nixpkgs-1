From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] opencloud-idp-web: init at 2.3.0
Date: Wed, 07 May 2025 10:56:01 +0000
Message-ID: <404891.patch.3c20fdf1f837@nixpkgs.nixlore.dev>
In-Reply-To: <404891@nixpkgs.nixlore.dev>
References: <404891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404891/commits/3c20fdf1f83773473aeac99e1f5b85c91211307f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/op/opencloud/idp-web.nix | 55 +++++++++++++++++++++++++++
 pkgs/by-name/op/opencloud/package.nix |  1 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/op/opencloud/idp-web.nix

diff --git a/pkgs/by-name/op/opencloud/idp-web.nix b/pkgs/by-name/op/opencloud/idp-web.nix
new file mode 100644
index 000000000000..914915399118
--- /dev/null
+++ b/pkgs/by-name/op/opencloud/idp-web.nix
@@ -0,0 +1,55 @@
+{
+  stdenvNoCC,
+  lib,
+  opencloud,
+  pnpm_10,
+  nodejs,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "opencloud-idp-web";
+
+  inherit (opencloud) version src;
+
+  pnpmRoot = "services/idp";
+
+  pnpmDeps = pnpm_10.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pnpmRoot}";
+    hash = "sha256-gFhWDYk3DcwUowZ9AQjCqHZL1oniK3YCNiG1cDGabYg=";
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
+    cp -v src/images/favicon.svg assets/identifier/static/favicon.svg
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
+  meta = {
+    description = "OpenCloud - IDP Web UI";
+    homepage = "https://github.com/opencloud-eu/opencloud";
+    changelog = "https://github.com/opencloud-eu/opencloud/blob/v${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      christoph-heiss
+      k900
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/op/opencloud/package.nix b/pkgs/by-name/op/opencloud/package.nix
index 3362c1459bf1..a3736dacbf12 100644
--- a/pkgs/by-name/op/opencloud/package.nix
+++ b/pkgs/by-name/op/opencloud/package.nix
@@ -96,6 +96,7 @@ buildGoModule rec {
 
   passthru = {
     web = callPackage ./web.nix { };
+    idp-web = callPackage ./idp-web.nix { };
     tests = { inherit (nixosTests) opencloud; };
     updateScript = nix-update-script { };
   };
