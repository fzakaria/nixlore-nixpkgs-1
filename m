From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-slim: 1.40.11 -> 1.41.7
Date: Sun, 19 Jan 2025 21:56:35 +0000
Message-ID: <375164.patch.05041fa0504b@nixpkgs.nixlore.dev>
In-Reply-To: <375164@nixpkgs.nixlore.dev>
References: <375164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375164/commits/05041fa0504be74522e4bc201f5596238c4b2e7a
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-slim/package.nix | 39 ++++++++++++++++---------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/do/docker-slim/package.nix b/pkgs/by-name/do/docker-slim/package.nix
index e2102287523d..3fe4b51584a3 100644
--- a/pkgs/by-name/do/docker-slim/package.nix
+++ b/pkgs/by-name/do/docker-slim/package.nix
@@ -3,28 +3,32 @@
   buildGoModule,
   fetchFromGitHub,
   makeBinaryWrapper,
+  nix-update-script,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
   pname = "docker-slim";
-  version = "1.40.11";
+  version = "1.41.7";
 
   src = fetchFromGitHub {
-    owner = "slimtoolkit";
-    repo = "slim";
-    rev = version;
-    hash = "sha256-X+1euWp4W53axbiBpL82bUPfod/JNhGVGWgOqKyhz6A=";
+    owner = "mintoolkit";
+    repo = "mint";
+    tag = version;
+    hash = "sha256-gPssqt3/irMeKQXxwSA2UZ0j1zLumdc1NLO9kogvjOI=";
   };
 
-  vendorHash = null;
+#  vendorHash = null;
 
   env.CGO_ENABLED = 0;
 
   subPackages = [
-    "cmd/slim"
-    "cmd/slim-sensor"
+    "cmd/mint"
+    "cmd/mint-sensor"
   ];
 
+  tags = [ "containers_image_openpgp" ];
+
   nativeBuildInputs = [ makeBinaryWrapper ];
 
   preBuild = ''
@@ -34,21 +38,30 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/slimtoolkit/slim/pkg/version.appVersionTag=${version}"
-    "-X github.com/slimtoolkit/slim/pkg/version.appVersionRev=${src.rev}"
+    "-X github.com/mintoolkit/mint/pkg/version.appVersionTag=${version}"
+    "-X github.com/mintoolkit/mint/pkg/version.appVersionRev=${src.rev}"
   ];
 
   # docker-slim tries to create its state dir next to the binary (inside the nix
   # store), so we set it to use the working directory at the time of invocation
   postInstall = ''
-    wrapProgram "$out/bin/slim" --add-flags '--state-path "$(pwd)"'
+    wrapProgram "$out/bin/mint" --add-flags '--state-path "$(pwd)"'
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Minify and secure Docker containers";
-    homepage = "https://slimtoolkit.org/";
-    changelog = "https://github.com/slimtoolkit/slim/raw/${version}/CHANGELOG.md";
+    homepage = "https://github.com/mintoolkit/mint"; # no domain registered yet
+    changelog = "https://github.com/mintoolkit/mint/raw/${version}/CHANGELOG.md";
     license = lib.licenses.asl20;
+    mainProgram = "mint";
     maintainers = with lib.maintainers; [
       Br1ght0ne
       mbrgm
