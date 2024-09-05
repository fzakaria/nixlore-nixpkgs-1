From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] jujutsu: run all tests
Date: Thu, 05 Sep 2024 03:25:13 +0000
Message-ID: <339702.patch.c38eb8dbaf8a@nixpkgs.nixlore.dev>
In-Reply-To: <339702@nixpkgs.nixlore.dev>
References: <339702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339702/commits/c38eb8dbaf8a5dc7e69bcdc3f39cb84bbc8c707a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jujutsu/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index c649d17c77e1..9ac2cc158b96 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -11,6 +11,9 @@
   openssl,
   darwin,
   libiconv,
+  git,
+  gnupg,
+  openssh,
   buildPackages,
   nix-update-script,
   testers,
@@ -38,7 +41,6 @@ rustPlatform.buildRustPackage {
     "--bin"
     "jj"
   ]; # don't install the fake editors
-  useNextest = false; # nextest is the upstream integration framework, but is problematic for test skipping
 
   nativeBuildInputs = [
     installShellFiles
@@ -58,6 +60,12 @@ rustPlatform.buildRustPackage {
       libiconv
     ];
 
+  nativeCheckInputs = [
+    git
+    gnupg
+    openssh
+  ];
+
   env = {
     # Disable vendored libraries.
     ZSTD_SYS_USE_PKG_CONFIG = "1";
@@ -79,11 +87,6 @@ rustPlatform.buildRustPackage {
         --zsh <(${jj} util completion zsh)
     '';
 
-  checkFlags = [
-    # signing tests spin up an ssh-agent and do git checkouts
-    "--skip=test_ssh_signing"
-  ];
-
   passthru = {
     updateScript = nix-update-script { };
     tests = {
