From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdragon-docker: init at 12.0.4
Date: Sun, 02 Mar 2025 04:20:28 +0000
Message-ID: <386309.patch.9fc73d87c46f@nixpkgs.nixlore.dev>
In-Reply-To: <386309@nixpkgs.nixlore.dev>
References: <386309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386309/commits/9fc73d87c46ffe2f26760d597adf0c7624c3e716
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../li/libdragon-docker/allow-write.patch     | 13 +++++
 pkgs/by-name/li/libdragon-docker/package.nix  | 55 +++++++++++++++++++
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/li/libdragon-docker/allow-write.patch
 create mode 100644 pkgs/by-name/li/libdragon-docker/package.nix

diff --git a/pkgs/by-name/li/libdragon-docker/allow-write.patch b/pkgs/by-name/li/libdragon-docker/allow-write.patch
new file mode 100644
index 000000000000..a474a7058aec
--- /dev/null
+++ b/pkgs/by-name/li/libdragon-docker/allow-write.patch
@@ -0,0 +1,13 @@
+diff --git a/pack.mjs b/pack.mjs
+index 9aed1c2..3dc3255 100644
+--- a/pack.mjs
++++ b/pack.mjs
+@@ -63,6 +63,8 @@ if (process.platform === 'win32') {
+   await $`codesign --remove-signature ${executablePath}`.nothrow();
+ }
+ 
++await $`chmod +w ${executablePath}`;
++
+ await $([
+   `npx postject ${executablePath} NODE_SEA_BLOB ${path.join(
+     'build',
diff --git a/pkgs/by-name/li/libdragon-docker/package.nix b/pkgs/by-name/li/libdragon-docker/package.nix
new file mode 100644
index 000000000000..26873d048e47
--- /dev/null
+++ b/pkgs/by-name/li/libdragon-docker/package.nix
@@ -0,0 +1,55 @@
+{
+  fetchFromGitHub,
+  fetchNpmDeps,
+  nodejs_22,
+  npmHooks,
+  stdenv,
+  lib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libdragon-docker";
+  version = "12.0.4";
+
+  src = fetchFromGitHub {
+    owner = "anacierdem";
+    repo = "libdragon-docker";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sSibqWh60d0LhuCkAnLwkitFD5XgRejyS3ptbacYjkk=";
+  };
+  patches = [ ./allow-write.patch ];
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-npm-deps-${finalAttrs.version}";
+    inherit (finalAttrs) src;
+    hash = "sha256-N/p5uexuGoNryx27+nNyDU4z3VkDT2x1FRis2OdA9Js=";
+  };
+
+  nativeBuildInputs = [
+    nodejs_22
+    npmHooks.npmConfigHook
+  ];
+
+  dontFixup = true;
+
+  buildPhase = ''
+    runHook preBuild
+    npm run pack ${finalAttrs.version}
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    mv build/libdragon-linux $out/bin/libdragon
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Docker container for easy development with DragonMinded libdragon";
+    homepage = "https://github.com/anacierdem/libdragon-docker";
+    license = lib.licenses.mit;
+    mainProgram = "libdragon";
+    maintainers = with lib.maintainers; [ phanirithvij ];
+  };
+})
