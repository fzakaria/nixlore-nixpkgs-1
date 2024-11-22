From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bun: fix hanging build on x86_64-darwin
Date: Fri, 22 Nov 2024 16:54:42 +0000
Message-ID: <358195.patch.07a431c62f30@nixpkgs.nixlore.dev>
In-Reply-To: <358195@nixpkgs.nixlore.dev>
References: <358195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358195/commits/07a431c62f30da45b92df914489dd9497c05402e
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit disables generating shell completions on x86_64-darwin
because Bun now requires AVX support to run, which is not available in
the version of Rosetta on our builders.

The baseline builds of bun now also require AVX support, making them a
non-option.
---
 pkgs/by-name/bu/bun/package.nix | 33 ++++++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
index d9eddfe394a8..8975db4fabbc 100644
--- a/pkgs/by-name/bu/bun/package.nix
+++ b/pkgs/by-name/bu/bun/package.nix
@@ -33,19 +33,30 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  postPhases = lib.optionals (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) [ "postPatchelf" ];
-  postPatchelf = ''
-    completions_dir=$(mktemp -d)
 
-    SHELL="bash" $out/bin/bun completions $completions_dir
-    SHELL="zsh" $out/bin/bun completions $completions_dir
-    SHELL="fish" $out/bin/bun completions $completions_dir
+  # We currently cannot generate completions for x86_64-darwin because bun requires avx support to run, which is:
+  # 1. Not currently supported by the version of Rosetta on our aarch64 builders
+  # 2. Is not correctly detected even on macOS 15+, where it is available through Rosetta
+  #
+  # The baseline builds are no longer an option because they too now require avx support.
+  postInstall =
+    lib.optionalString
+      (
+        stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform
+        && !(stdenvNoCC.hostPlatform.isDarwin && stdenvNoCC.hostPlatform.isx86_64)
+      )
+      ''
+        completions_dir=$(mktemp -d)
 
-    installShellCompletion --name bun \
-      --bash $completions_dir/bun.completion.bash \
-      --zsh $completions_dir/_bun \
-      --fish $completions_dir/bun.fish
-  '';
+        SHELL="bash" $out/bin/bun completions $completions_dir
+        SHELL="zsh" $out/bin/bun completions $completions_dir
+        SHELL="fish" $out/bin/bun completions $completions_dir
+
+        installShellCompletion --name bun \
+          --bash $completions_dir/bun.completion.bash \
+          --zsh $completions_dir/_bun \
+          --fish $completions_dir/bun.fish
+      '';
 
   passthru = {
     sources = {
