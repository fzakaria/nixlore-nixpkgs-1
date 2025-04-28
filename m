From: "maryjane" <ndukauba.oluchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] atomic-{cli,browser,server}: init at 0.40.0
Date: Mon, 28 Apr 2025 18:59:04 +0000
Message-ID: <402598.patch.d86473738aee@nixpkgs.nixlore.dev>
In-Reply-To: <402598@nixpkgs.nixlore.dev>
References: <402598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402598/commits/d86473738aeed77231ba64491ce643d733d131d9
X-GitHub-Login: OluchiTheAnalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atomic-browser/package.nix | 54 ++++++++++++++++++++++
 pkgs/by-name/at/atomic-cli/package.nix     | 24 ++++++++++
 pkgs/by-name/at/atomic-server/package.nix  | 12 ++---
 3 files changed, 84 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/at/atomic-browser/package.nix
 create mode 100644 pkgs/by-name/at/atomic-cli/package.nix

diff --git a/pkgs/by-name/at/atomic-browser/package.nix b/pkgs/by-name/at/atomic-browser/package.nix
new file mode 100644
index 000000000000..3999ea82566d
--- /dev/null
+++ b/pkgs/by-name/at/atomic-browser/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  nodejs,
+  fetchFromGitHub,
+  pnpm_9,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "atomic-browser";
+  version = "0.40.0";
+
+  src = fetchFromGitHub {
+    owner = "atomicdata-dev";
+    repo = "atomic-server";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-iZRKgRQL/+6RavFMWEugpd8+sWgXgE+itqak5BZe51s=";
+  };
+
+  sourceRoot = "source/browser";
+
+  pnpmDeps = pnpm_9.fetchDeps {
+    pname = finalAttrs.pname;
+    version = finalAttrs.version;
+    hash = "sha256-EurqNHOkUuu3bJ028Dz7y4ZWqKR46Vj798jbvDGA3g4=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_9.configHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  buildPhase = ''
+    pnpm run build
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    cp -R ./data-browser/dist/ $out/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "GUI for viewing, editing and browsing Atomic Data";
+    homepage = "https://github.com/atomicdata-dev/atomic-server/tree/develop/browser";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    teams = with lib.teams; [ ngi ];
+    maintainers = [ lib.maintainers.oluchitheanalyst ];
+  };
+})
diff --git a/pkgs/by-name/at/atomic-cli/package.nix b/pkgs/by-name/at/atomic-cli/package.nix
new file mode 100644
index 000000000000..e69a1ed6beb9
--- /dev/null
+++ b/pkgs/by-name/at/atomic-cli/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  runCommand,
+  atomic-server,
+}:
+
+runCommand "atomic-cli"
+  {
+    pname = "atomic-cli";
+    version = atomic-server.version;
+    meta = {
+      description = "Symlinked CLI tool for interacting with Atomic Data servers";
+      homepage = atomic-server.meta.homepage;
+      license = atomic-server.meta.license;
+      mainProgram = "atomic-cli";
+      maintainers = [ lib.maintainers.oluchitheanalyst ];
+      platforms = lib.platforms.all;
+      teams = with lib.teams; [ ngi ];
+    };
+  }
+  ''
+    mkdir -p "$out/bin"
+    ln -s "${atomic-server}/bin/atomic-cli" "$out/bin/atomic-cli"
+  ''
diff --git a/pkgs/by-name/at/atomic-server/package.nix b/pkgs/by-name/at/atomic-server/package.nix
index 35cb56d7cb1e..2e8358b42640 100644
--- a/pkgs/by-name/at/atomic-server/package.nix
+++ b/pkgs/by-name/at/atomic-server/package.nix
@@ -18,19 +18,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-iZRKgRQL/+6RavFMWEugpd8+sWgXgE+itqak5BZe51s=";
   };
 
-  useFetchCargoVendor = true;
   cargoHash = "sha256-Lf3IjITpfAhPAznUNZyl1WJtWxNUmySPlzvsPHl7t68=";
 
   postUnpack = ''
     mkdir -p source/server/assets_tmp
     cp -r ${atomic-browser}/* source/server/assets_tmp
   '';
+
+  inputsFrom = [ atomic-browser ];
+
+  doCheck = false;
+
   passthru.updateScript = nix-update-script { };
 
   nativeBuildInputs = [ nasm ];
 
-  doCheck = false; # TODO(jl): broken upstream
-
   meta = {
     description = "Reference implementation for the Atomic Data specification";
     homepage = "https://docs.atomicdata.dev";
@@ -38,8 +40,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     platforms = lib.platforms.all;
     mainProgram = "atomic-server";
     teams = with lib.teams; [ ngi ];
-    maintainers = with lib.maintainers; [
-      oluchitheanalyst
-    ];
+    maintainers = [ lib.maintainers.oluchitheanalyst ];
   };
 })
