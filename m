From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docmost: init at 0.5.0
Date: Wed, 13 Nov 2024 22:26:49 +0000
Message-ID: <355762.patch.8d607a3c67ce@nixpkgs.nixlore.dev>
In-Reply-To: <355762@nixpkgs.nixlore.dev>
References: <355762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355762/commits/8d607a3c67cea0e46ea0eab54c1b716ab3e61ab5
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docmost/bcrypt-lib.nix | 49 ++++++++++++++
 pkgs/by-name/do/docmost/package.nix    | 93 ++++++++++++++++++++++++++
 2 files changed, 142 insertions(+)
 create mode 100644 pkgs/by-name/do/docmost/bcrypt-lib.nix
 create mode 100644 pkgs/by-name/do/docmost/package.nix

diff --git a/pkgs/by-name/do/docmost/bcrypt-lib.nix b/pkgs/by-name/do/docmost/bcrypt-lib.nix
new file mode 100644
index 000000000000..d8ecf08783bc
--- /dev/null
+++ b/pkgs/by-name/do/docmost/bcrypt-lib.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  node-pre-gyp,
+}:
+let
+  version = "5.1.1";
+in
+buildNpmPackage {
+  pname = "bcrypt-lib";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "kelektiv";
+    repo = "node.bcrypt.js";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-mgfYEgvgC5JwgUhU8Kn/f1D7n9ljnIODkKotEcxQnDQ=";
+  };
+
+  npmDepsHash = "sha256-CPXZ/yLEjTBIyTPVrgCvb+UGZJ6yRZUJOvBSZpLSABY=";
+
+  nativeBuildInputs = [
+    node-pre-gyp
+  ];
+
+  npmBuildScript = "install";
+
+  buildPhase = ''
+    runHook preBuild
+    node-pre-gyp install --build-from-source
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r lib -t $out
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Library that helps with hashing passwords";
+    homepage = "https://github.com/kelektiv/node.bcrypt.js";
+    license = with lib.licenses; [ mit ];
+    platforms = with lib.platforms; linux ++ darwin ++ windows;
+    maintainers = with lib.maintainers; [ pluiedev ];
+  };
+}
diff --git a/pkgs/by-name/do/docmost/package.nix b/pkgs/by-name/do/docmost/package.nix
new file mode 100644
index 000000000000..6aa792fdd546
--- /dev/null
+++ b/pkgs/by-name/do/docmost/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  callPackage,
+  stdenv,
+  fetchFromGitHub,
+  nodejs,
+  pnpm,
+  faketty,
+  makeBinaryWrapper,
+  jq,
+}:
+let
+  bcrypt-lib = callPackage ./bcrypt-lib.nix { };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "docmost";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "docmost";
+    repo = "docmost";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-IsnPIltC+xvkzqcioX4SLEcIBK3z+prlSQkgLfhsR8k=";
+  };
+
+  outputs = [
+    "out"
+    "client"
+  ];
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm.configHook
+    # See https://github.com/nrwl/nx/issues/22445 for why this is necessary
+    faketty
+    makeBinaryWrapper
+    jq
+  ];
+
+  pnpmWorkspaces = [
+    "@docmost/editor-ext"
+    "client"
+    "server"
+  ];
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    hash = "sha256-L3+eUwwoXPUYV9NIuG3MmqZH9gIsQJmu8zGIy/v2oF0=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    faketty pnpm nx run @docmost/editor-ext:build
+    faketty pnpm build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    mkdir -p $client
+    cp -r apps/client/dist $client
+
+    mkdir -p $out/bin
+    cp -r apps/server/dist $out/dist
+    cp -r node_modules $out/node_modules
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/docmost \
+      --add-flags "$out/dist/main.js"
+  '';
+
+  postFixup = ''
+    # Fix bcrypt node module
+    install -D ${bcrypt-lib}/lib/binding/napi-v3/bcrypt_lib.node -t $out/node_modules/.pnpm/bcrypt@${bcrypt-lib.version}/node_modules/bcrypt/lib/binding/napi-v3
+  '';
+
+  passthru.bcrypt-lib = bcrypt-lib;
+
+  meta = {
+    description = "https://docmost.com/";
+    homepage = "https://github.com/docmost/docmost";
+    changelog = "https://github.com/docmost/docmost/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [ agpl3Only ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+    inherit (nodejs.meta) platforms;
+    mainProgram = "docmost";
+  };
+})
