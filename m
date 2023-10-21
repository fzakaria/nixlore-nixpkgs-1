From: "Frank Moda" <fmoda3@mac.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] homebridge-config-ui-x: init at 5.1.0
Date: Sat, 21 Oct 2023 01:17:54 +0000
Message-ID: <262427.patch.30f32e9dd2b4@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427/commits/30f32e9dd2b448a1e7362a18a773cb6b6511d17d
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ho/homebridge-config-ui-x/package.nix     | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/ho/homebridge-config-ui-x/package.nix

diff --git a/pkgs/by-name/ho/homebridge-config-ui-x/package.nix b/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
new file mode 100644
index 000000000000..e63069768dda
--- /dev/null
+++ b/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  buildNpmPackage,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  npmHooks,
+  python3,
+  cacert,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "homebridge-config-ui-x";
+  version = "5.1.0";
+
+  src = fetchFromGitHub {
+    owner = "homebridge";
+    repo = "homebridge-config-ui-x";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-asyNIiNv0bGD6fT4VTSp1W6f3dudkdZsVOc3KKOi4OY=";
+  };
+
+  # Deps hash for the root package
+  npmDepsHash = "sha256-XkdpR8yDNuP+681JIsKwHnY/Us83JGaAXJNBnGIU2UI=";
+
+  # Deps src and hash for ui subdirectory
+  npmDeps_ui = fetchNpmDeps {
+    name = "npm-deps-ui";
+    src = "${finalAttrs.src}/ui";
+    hash = "sha256-vwJcls72nzbbtC4YXasgGWtgIVV4AMuNwIkEJuubP2Q=";
+  };
+
+  # Need to also run npm ci in the ui subdirectory
+  preBuild = ''
+    # Tricky way to run npmConfigHook multiple times
+    (
+      source ${npmHooks.npmConfigHook}/nix-support/setup-hook
+      npmRoot=ui npmDeps=${finalAttrs.npmDeps_ui} makeCacheWritable= npmConfigHook
+    )
+    # Required to prevent "ng build" from failing due to
+    # prompting user for autocompletion
+    export CI=true
+  '';
+
+  # On darwin, the build failed because openpty() is not declared
+  # Uses the prebuild version of @homebridge/node-pty-prebuilt-multiarch instead
+  # Remove this (and the makeCacheWritable in preBuild), once we fix
+  # compiling node-pty on darwin
+  makeCacheWritable = stdenv.hostPlatform.isDarwin;
+
+  nativeBuildInputs = [
+    python3
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ cacert ];
+
+  meta = {
+    description = "Configure Homebridge, monitor and backup from a browser";
+    homepage = "https://github.com/homebridge/homebridge-config-ui-x";
+    license = lib.licenses.mit;
+    mainProgram = "homebridge-config-ui-x";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ fmoda3 ];
+    # Works on darwin when not in sandbox because it downloads a prebuilt binary
+    # for node-pty at build time, which does not work in sandbox.
+    # Need to figure out why this error occurs:
+    # ../src/unix/pty.cc:478:13: error: use of undeclared identifier 'openpty'
+    # int ret = openpty(&master, &slave, nullptr, NULL, static_cast<winsize*>(&winp));
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
