From: "j" <junglerobba@jngl.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmux-sessionizer: 0.4.4 -> 0.4.5
Date: Wed, 12 Mar 2025 08:22:52 +0000
Message-ID: <389163.patch.749a74d9e237@nixpkgs.nixlore.dev>
In-Reply-To: <389163@nixpkgs.nixlore.dev>
References: <389163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389163/commits/749a74d9e23731d1cea0133aa76f13c5860eb8a2
X-GitHub-Login: junglerobba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmux-sessionizer/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
index 877650f9b8b6..37bfd5a8aa8e 100644
--- a/pkgs/tools/misc/tmux-sessionizer/default.nix
+++ b/pkgs/tools/misc/tmux-sessionizer/default.nix
@@ -13,7 +13,7 @@
 let
 
   name = "tmux-sessionizer";
-  version = "0.4.4";
+  version = "0.4.5";
 
 in
 rustPlatform.buildRustPackage {
@@ -24,11 +24,11 @@ rustPlatform.buildRustPackage {
     owner = "jrmoulton";
     repo = name;
     rev = "v${version}";
-    hash = "sha256-4xwpenoAVGKdVO3eSS4BhaEcwpNPGA5Ozie53focDlA=";
+    hash = "sha256-uoSm9oWZSiqwsg7dVVMay9COL5MEK3a5Pd+D66RzzPM=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-NFM9tZQIR9Rw9uSlqxhbNnmwe3xqK+dv/qyJBHfEmi4=";
+  cargoHash = "sha256-fd0IEORqnqxKN9zisXTT0G8CwRNVsGd3HZmCVY5DKsM=";
 
   passthru.tests.version = testers.testVersion {
     package = tmux-sessionizer;
@@ -46,9 +46,9 @@ rustPlatform.buildRustPackage {
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd tms \
-      --bash <($out/bin/tms --generate bash) \
-      --fish <($out/bin/tms --generate fish) \
-      --zsh <($out/bin/tms --generate zsh)
+      --bash <(COMPLETE=bash $out/bin/tms) \
+      --fish <(COMPLETE=fish $out/bin/tms) \
+      --zsh <(COMPLETE=zsh $out/bin/tms)
   '';
 
   meta = with lib; {
