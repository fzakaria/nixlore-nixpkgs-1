From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] uv: fix cross compilation
Date: Sat, 23 Nov 2024 02:01:50 +0000
Message-ID: <358291.patch.113c8aefcdea@nixpkgs.nixlore.dev>
In-Reply-To: <358291@nixpkgs.nixlore.dev>
References: <358291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358291/commits/113c8aefcdeaf49f69ec626590d1e6455aab9bf5
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uv/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index 1f2f16d5d709..56b2f76b82fc 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -1,5 +1,7 @@
 {
   lib,
+  stdenv,
+  buildPackages,
   cmake,
   fetchFromGitHub,
   installShellFiles,
@@ -42,13 +44,17 @@ python3Packages.buildPythonApplication rec {
     "uv"
   ];
 
-  postInstall = ''
-    export HOME=$TMPDIR
-    installShellCompletion --cmd uv \
-      --bash <($out/bin/uv --generate-shell-completion bash) \
-      --fish <($out/bin/uv --generate-shell-completion fish) \
-      --zsh <($out/bin/uv --generate-shell-completion zsh)
-  '';
+  postInstall =
+    let
+      uv = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/uv";
+    in
+    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+      export HOME=$TMPDIR
+      installShellCompletion --cmd uv \
+        --bash <(${uv} --generate-shell-completion bash) \
+        --fish <(${uv} --generate-shell-completion fish) \
+        --zsh <(${uv} --generate-shell-completion zsh)
+    '';
 
   pythonImportsCheck = [ "uv" ];
 
