From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taler-wallet-core: init at 0.12.12
Date: Wed, 21 Aug 2024 15:09:39 +0000
Message-ID: <336337.patch.981db5937262@nixpkgs.nixlore.dev>
In-Reply-To: <336337@nixpkgs.nixlore.dev>
References: <336337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336337/commits/981db5937262ea0fa639a1a6e1b689c7bd338289
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Atemu <git@atemu.net>

Adapted from https://github.com/ngi-nix/ngipkgs/blob/4dfe0968fc1c00d728231826614f2297d5bf3a88/pkgs/by-name/taler-wallet-core/package.nix

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/by-name/ta/taler-wallet-core/package.nix | 110 ++++++++++++++++++
 1 file changed, 110 insertions(+)
 create mode 100644 pkgs/by-name/ta/taler-wallet-core/package.nix

diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
new file mode 100644
index 000000000000..7e1434e64aed
--- /dev/null
+++ b/pkgs/by-name/ta/taler-wallet-core/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  stdenv,
+  esbuild,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchgit,
+  srcOnly,
+  removeReferencesTo,
+  nodejs,
+  pnpm,
+  python3,
+  git,
+  jq,
+  zip,
+}:
+let
+  nodeSources = srcOnly nodejs;
+  esbuild' = esbuild.override {
+    buildGoModule =
+      args:
+      buildGoModule (
+        args
+        // rec {
+          version = "0.19.9";
+          src = fetchFromGitHub {
+            owner = "evanw";
+            repo = "esbuild";
+            rev = "v${version}";
+            hash = "sha256-GiQTB/P+7uVGZfUaeM7S/5lGvfHlTl/cFt7XbNfE0qw=";
+          };
+          vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
+        }
+      );
+  };
+  customPython = python3.withPackages (p: [ p.setuptools ]);
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "taler-wallet-core";
+  version = "0.12.12";
+
+  src = fetchgit {
+    url = "https://git.taler.net/wallet-core.git";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-36P74gRFSdDzyas/OFyjdwnoIT3sjVmSs/N4ozld7sE=";
+  };
+
+  nativeBuildInputs = [
+    customPython
+    nodejs
+    pnpm.configHook
+    git
+    jq
+    zip
+  ];
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-7az1wJ6BK9nPKirtW/fmXo3013JCPf+TNk/aG/mGTfo=";
+  };
+
+  buildInputs = [ nodejs ];
+
+  # Make a fake git repo with a commit.
+  # Without this, the package does not build.
+  postUnpack = ''
+    git init -b master
+    git config user.email "root@localhost"
+    git config user.name "root"
+    git commit --allow-empty -m "Initial commit"
+  '';
+
+  postPatch = ''
+    patchShebangs packages/*/*.mjs
+    substituteInPlace pnpm-lock.yaml \
+      --replace-fail "esbuild: 0.12.29" "esbuild: ${esbuild'.version}"
+  '';
+
+  preConfigure = ''
+    ./bootstrap
+  '';
+
+  # After the pnpm configure, we need to build the binaries of all instances
+  # of better-sqlite3. It has a native part that it wants to build using a
+  # script which is disallowed.
+  # Adapted from mkYarnModules.
+  preBuild = ''
+    for f in $(find -path '*/node_modules/better-sqlite3' -type d); do
+      (cd "$f" && (
+      npm run build-release --offline --nodedir="${nodeSources}"
+      find build -type f -exec \
+        ${lib.getExe removeReferencesTo} \
+        -t "${nodeSources}" {} \;
+      ))
+    done
+  '';
+
+  env.ESBUILD_BINARY_PATH = lib.getExe esbuild';
+
+  meta = {
+    homepage = "https://git.taler.net/wallet-core.git/";
+    description = "CLI wallet for GNU Taler written in TypeScript and Anastasis Web UI";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [
+      # maintained by the team working on NGI-supported software, no group for this yet
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "taler-wallet-cli";
+  };
+})
