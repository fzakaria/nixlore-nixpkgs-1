From: "Brian McGee" <brian@bmcgee.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sops: add a convenience function for wrapping age plugins
Date: Tue, 01 Apr 2025 14:07:39 +0000
Message-ID: <395189.patch.5d9c67a8f791@nixpkgs.nixlore.dev>
In-Reply-To: <395189@nixpkgs.nixlore.dev>
References: <395189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395189/commits/5d9c67a8f79143a9e7da17f333122d27ab53e819
X-GitHub-Login: brianmcgee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sops/package.nix | 32 +++++++++++++++++++++++++-------
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/so/sops/package.nix b/pkgs/by-name/so/sops/package.nix
index 4705134f6b27..0a80ffce37f4 100644
--- a/pkgs/by-name/so/sops/package.nix
+++ b/pkgs/by-name/so/sops/package.nix
@@ -5,16 +5,19 @@
   installShellFiles,
   versionCheckHook,
   nix-update-script,
+  makeWrapper,
+  runCommand,
+  age,
 }:
 
-buildGoModule rec {
+buildGoModule (final: {
   pname = "sops";
   version = "3.10.1";
 
   src = fetchFromGitHub {
     owner = "getsops";
-    repo = pname;
-    tag = "v${version}";
+    repo = final.pname;
+    tag = "v${final.version}";
     hash = "sha256-LdsuN243oQ/L6LYgynb7Kw60alXn5IfUfhY0WaZFVCU=";
   };
 
@@ -25,10 +28,13 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/getsops/sops/v3/version.Version=${version}"
+    "-X github.com/getsops/sops/v3/version.Version=${final.version}"
   ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
 
   postInstall = ''
     installShellCompletion --cmd sops --bash ${./bash_autocomplete}
@@ -41,10 +47,22 @@ buildGoModule rec {
 
   passthru.updateScript = nix-update-script { };
 
+  # wrap sops with age plugins
+  passthru.withAgePlugins =
+    filter:
+    runCommand "sops-${final.version}-with-age-plugins"
+      {
+        nativeBuildInputs = [ makeWrapper ];
+      }
+      ''
+        makeWrapper ${lib.getBin final.finalPackage}/bin/sops $out/bin/sops \
+          --prefix PATH : "${lib.makeBinPath (filter age.passthru.plugins)}"
+      '';
+
   meta = {
     homepage = "https://getsops.io/";
     description = "Simple and flexible tool for managing secrets";
-    changelog = "https://github.com/getsops/sops/blob/v${version}/CHANGELOG.rst";
+    changelog = "https://github.com/getsops/sops/blob/v${final.version}/CHANGELOG.rst";
     mainProgram = "sops";
     maintainers = with lib.maintainers; [
       Scrumplex
@@ -52,4 +70,4 @@ buildGoModule rec {
     ];
     license = lib.licenses.mpl20;
   };
-}
+})
