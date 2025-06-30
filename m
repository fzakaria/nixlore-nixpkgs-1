From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] reactive-resume: init at 4.4.4
Date: Mon, 30 Jun 2025 09:28:48 +0000
Message-ID: <421196.patch.767c2fbf4b69@nixpkgs.nixlore.dev>
In-Reply-To: <421196@nixpkgs.nixlore.dev>
References: <421196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421196/commits/767c2fbf4b6920567125322dad65f1cd785685ca
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
Co-authored-by: Gergő Gutyina <gutyina.gergo.2@gmail.com>
---
 pkgs/by-name/re/reactive-resume/package.nix | 69 +++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/re/reactive-resume/package.nix

diff --git a/pkgs/by-name/re/reactive-resume/package.nix b/pkgs/by-name/re/reactive-resume/package.nix
new file mode 100644
index 000000000000..b31aca5e8ba0
--- /dev/null
+++ b/pkgs/by-name/re/reactive-resume/package.nix
@@ -0,0 +1,69 @@
+{
+  faketty,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  nodejs,
+  openssl,
+  pnpm,
+  prisma-engines,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "reactive-resume";
+  version = "4.4.4";
+
+  src = fetchFromGitHub {
+    owner = "AmruthPillai";
+    repo = "Reactive-Resume";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-A+pa+9kj0G/RpvKoiwS3X8NPDNzvsfAaWMrZEy7RZ40=";
+  };
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 1;
+    hash = "sha256-l5cUyAH/Fg/8T3JrneoIrfqkMWBrhIuf1PCIBkb9X4A=";
+  };
+
+  buildInputs = [ openssl ];
+  nativeBuildInputs = [
+    faketty
+    nodejs
+    pnpm.configHook
+    prisma-engines
+  ];
+
+  # `faketty` workaround for https://github.com/nrwl/nx/issues/22445
+  buildPhase = ''
+    runHook preBuild
+
+    faketty pnpm run build --disableRemoteCache=true --nxBail=true --outputStyle=static --tui=false
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp --recursive dist "$out"
+    cp --recursive node_modules "$out/apps/server"
+    chmod a-x "$out"/apps/client/templates/jpg/*.jpg # https://github.com/AmruthPillai/Reactive-Resume/pull/2346
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Resume builder";
+    homepage = "https://rxresu.me/";
+    changelog = "https://github.com/AmruthPillai/Reactive-Resume/releases";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      l0b0
+    ];
+    platforms = lib.platforms.all;
+  };
+})
