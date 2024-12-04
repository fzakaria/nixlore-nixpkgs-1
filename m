From: "Jean-Luc Jox" <jeanluc.jox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcl: 0.10.9 -> 0.10.10
Date: Wed, 04 Dec 2024 03:47:37 +0000
Message-ID: <361641.patch.a012e681284f@nixpkgs.nixlore.dev>
In-Reply-To: <361641@nixpkgs.nixlore.dev>
References: <361641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361641/commits/a012e681284f114e46f751ef4d6ea9c6806dcf30
X-GitHub-Login: jljox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcl/package.nix | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/kc/kcl/package.nix b/pkgs/by-name/kc/kcl/package.nix
index 649689730164..8954e5423ddb 100644
--- a/pkgs/by-name/kc/kcl/package.nix
+++ b/pkgs/by-name/kc/kcl/package.nix
@@ -6,20 +6,19 @@
   kclvm_cli,
   kclvm,
   lib,
-  makeWrapper,
   nix-update-script,
   stdenv,
 }:
 
 buildGoModule rec {
   pname = "kcl";
-  version = "0.10.9";
+  version = "0.10.10";
 
   src = fetchFromGitHub {
     owner = "kcl-lang";
     repo = "cli";
     rev = "v${version}";
-    hash = "sha256-V9HLUv018gCkzrt1mGNENZVjXCSvqEneQIgIwxawxKM=";
+    hash = "sha256-zv1YH/0JmNcWbyx9RLhyWykPbL34jnUbdy1HSZiYz3s=";
   };
 
   vendorHash = "sha256-y8KWiy6onZmYdpanXcSQDmYv51pLfo1NTdg+EaR6p0E=";
@@ -33,7 +32,6 @@ buildGoModule rec {
 
   nativeBuildInputs = [
     installShellFiles
-    makeWrapper
   ];
 
   buildInputs =
@@ -55,21 +53,19 @@ buildGoModule rec {
     done
   '';
 
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    set -o pipefail
+    $out/bin/kcl --version | grep $version
+    $out/bin/kcl <(echo 'hello = "KCL"') | grep "hello: KCL"
+    runHook postInstallCheck
+  '';
+
   # By default, libs and bins are stripped. KCL will crash on darwin if they are.
   dontStrip = stdenv.hostPlatform.isDarwin;
 
-  # env vars https://github.com/kcl-lang/kcl-go/blob/main/pkg/env/env.go#L29
-  postFixup = ''
-    wrapProgram $out/bin/kcl \
-      --prefix PATH : "${
-        lib.makeBinPath [
-          kclvm
-          kclvm_cli
-        ]
-      }" \
-      --prefix KCL_LIB_HOME : "${lib.makeLibraryPath [ kclvm ]}" \
-      --prefix KCL_GO_DISABLE_INSTALL_ARTIFACT : false
-  '';
+  doCheck = true;
 
   updateScript = nix-update-script { };
 
