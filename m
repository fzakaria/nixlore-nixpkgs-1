From: "Hentioe" <meow.i5.br@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: 2024.5.9 -> 2024.8.13
Date: Mon, 26 Aug 2024 23:05:35 +0000
Message-ID: <337584.patch.34f6ab6f0b4b@nixpkgs.nixlore.dev>
In-Reply-To: <337584@nixpkgs.nixlore.dev>
References: <337584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337584/commits/34f6ab6f0b4b3378d3c7086d21c9a55506573f14
X-GitHub-Login: Hentioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mise/default.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/mise/default.nix b/pkgs/tools/misc/mise/default.nix
index eb8a537b5a93..2549f2a0a7de 100644
--- a/pkgs/tools/misc/mise/default.nix
+++ b/pkgs/tools/misc/mise/default.nix
@@ -17,13 +17,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mise";
-  version = "2024.5.9";
+  version = "2024.8.13";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     rev = "v${version}";
-    hash = "sha256-vmY+uI/NqMCLJwJaQU+aDppmn5OSLPUIbeqCSlN8Xb0=";
+    hash = "sha256-XarSfCjEwL1ps2Kwla0lLybpfjNUcIuvTD0kb5YiKgU=";
 
     # registry is not needed for compilation nor for tests.
     # contains files with the same name but different case, which cause problems with hash on darwin
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage rec {
     '';
   };
 
-  cargoHash = "sha256-7kcs1vOM68uKjMrRn8jGI6mgXd90TeMUeYWnAGl8sgE=";
+  cargoHash = "sha256-F+CGCk1U+I0htfWw1ZTl02lBhzSxk19hM7VjTWM8T10=";
 
   nativeBuildInputs = [ installShellFiles pkg-config ];
   buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];
@@ -41,20 +41,27 @@ rustPlatform.buildRustPackage rec {
     patchShebangs --build \
       ./test/data/plugins/**/bin/* \
       ./src/fake_asdf.rs \
+      ./src/cli/generate/git_pre_commit.rs \
+      ./src/cli/generate/snapshots/*.snap \
       ./src/cli/reshim.rs \
       ./test/cwd/.mise/tasks/filetask
 
+    substituteInPlace ./src/test.rs \
+      --replace-fail '/usr/bin/env bash' '${bash}/bin/bash'
+
     substituteInPlace ./src/env_diff.rs \
-      --replace '"bash"' '"${bash}/bin/bash"'
+      --replace-fail '"bash"' '"${bash}/bin/bash"'
 
     substituteInPlace ./src/cli/direnv/exec.rs \
-      --replace '"env"' '"${coreutils}/bin/env"' \
-      --replace 'cmd!("direnv"' 'cmd!("${direnv}/bin/direnv"'
+      --replace-fail '"env"' '"${coreutils}/bin/env"' \
+      --replace-fail 'cmd!("direnv"' 'cmd!("${direnv}/bin/direnv"'
   '';
 
   checkFlags = [
     # Requires .git directory to be present
     "--skip=cli::plugins::ls::tests::test_plugin_list_urls"
+    "--skip=cli::generate::git_pre_commit::tests::test_git_pre_commit"
+    "--skip=cli::generate::github_action::tests::test_github_action"
   ];
   cargoTestFlags = [ "--all-features" ];
   # some tests access the same folders, don't test in parallel to avoid race conditions
