From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] yara-x: build with buildCAPI
Date: Sun, 16 Mar 2025 23:26:22 +0000
Message-ID: <390528.patch.d259e97bd754@nixpkgs.nixlore.dev>
In-Reply-To: <390528@nixpkgs.nixlore.dev>
References: <390528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390528/commits/d259e97bd75464f544369dcf496138befa1b80f3
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yara-x/package.nix | 34 +++++++++++++-----------------
 1 file changed, 15 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ya/yara-x/package.nix b/pkgs/by-name/ya/yara-x/package.nix
index 4d6766cb0b5d..23ac0fc4e98d 100644
--- a/pkgs/by-name/ya/yara-x/package.nix
+++ b/pkgs/by-name/ya/yara-x/package.nix
@@ -1,11 +1,9 @@
 {
   lib,
-  rust,
   stdenv,
   fetchFromGitHub,
   rustPlatform,
   installShellFiles,
-  cargo-c,
   testers,
   yara-x,
 }:
@@ -14,6 +12,12 @@ rustPlatform.buildRustPackage rec {
   pname = "yara-x";
   version = "0.13.0";
 
+  outputs = [
+    "out"
+    "bin"
+    "dev"
+  ];
+
   src = fetchFromGitHub {
     owner = "VirusTotal";
     repo = "yara-x";
@@ -24,25 +28,16 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-pD4qyw+TTpmcoX1N3C65VelYszYifm9sFOsEkXEysvo=";
 
-  nativeBuildInputs = [
-    installShellFiles
-    cargo-c
-  ];
+  buildCAPI = true;
 
-  postBuild = ''
-    ${rust.envVars.setEnv} cargo cbuild --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-  '';
+  nativeBuildInputs = [ installShellFiles ];
 
-  postInstall =
-    ''
-      ${rust.envVars.setEnv} cargo cinstall --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-    ''
-    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-      installShellCompletion --cmd yr \
-        --bash <($out/bin/yr completion bash) \
-        --fish <($out/bin/yr completion fish) \
-        --zsh <($out/bin/yr completion zsh)
-    '';
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd yr \
+      --bash <($bin/bin/yr completion bash) \
+      --fish <($bin/bin/yr completion fish) \
+      --zsh <($bin/bin/yr completion zsh)
+  '';
 
   passthru.tests.version = testers.testVersion {
     package = yara-x;
@@ -58,5 +53,6 @@ rustPlatform.buildRustPackage rec {
       lesuisse
     ];
     mainProgram = "yr";
+    pkgConfigModules = [ "yara_x_capi" ];
   };
 }
