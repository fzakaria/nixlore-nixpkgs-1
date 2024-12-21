From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitleaks: migrate to versionCheckHook
Date: Sat, 21 Dec 2024 10:28:57 +0000
Message-ID: <367066.patch.080f38599bd7@nixpkgs.nixlore.dev>
In-Reply-To: <367066@nixpkgs.nixlore.dev>
References: <367066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367066/commits/080f38599bd7472151df6e1d811efde8a15f69a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitleaks/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gi/gitleaks/package.nix b/pkgs/by-name/gi/gitleaks/package.nix
index adfdf7a7eccc..063e64e2b333 100644
--- a/pkgs/by-name/gi/gitleaks/package.nix
+++ b/pkgs/by-name/gi/gitleaks/package.nix
@@ -5,8 +5,8 @@
   fetchFromGitHub,
   gitleaks,
   installShellFiles,
-  testers,
   nix-update-script,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -28,7 +28,10 @@ buildGoModule rec {
     "-X=github.com/zricethezav/gitleaks/v${lib.versions.major version}/cmd.Version=${version}"
   ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    versionCheckHook
+  ];
 
   # With v8 the config tests are blocking
   doCheck = false;
@@ -40,10 +43,7 @@ buildGoModule rec {
       --zsh <($out/bin/${pname} completion zsh)
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = gitleaks;
-    command = "${pname} version";
-  };
+  doInstallCheck = true;
 
   passthru.updateScript = nix-update-script { };
 
