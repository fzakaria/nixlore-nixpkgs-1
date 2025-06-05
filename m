From: =?utf-8?q?Kalle_Ahlstr=C3=B6m?= <kalle.ahlstrom@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dive: add shell completion
Date: Thu, 05 Jun 2025 01:15:53 +0000
Message-ID: <414102.patch.3555936f7712@nixpkgs.nixlore.dev>
In-Reply-To: <414102@nixpkgs.nixlore.dev>
References: <414102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414102/commits/3555936f7712f80b4c556748d993d9de93995d20
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Kenichi Kamiya <kachick1@gmail.com>
---
 pkgs/by-name/di/dive/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/dive/package.nix b/pkgs/by-name/di/dive/package.nix
index 46a3a530c126..d051c1771386 100644
--- a/pkgs/by-name/di/dive/package.nix
+++ b/pkgs/by-name/di/dive/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   fetchFromGitHub,
   pkg-config,
+  installShellFiles,
   btrfs-progs,
   gpgme,
   lvm2,
@@ -21,7 +22,10 @@ buildGoModule rec {
 
   vendorHash = "sha256-egsFnnHZMPRTJeFw6uByE9OJH06zqKRTvQi9XhegbDI=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     btrfs-progs
@@ -35,6 +39,13 @@ buildGoModule rec {
     "-X main.version=${version}"
   ];
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd dive \
+      --bash <($out/bin/dive completion bash) \
+      --fish <($out/bin/dive completion fish) \
+      --zsh <($out/bin/dive completion zsh)
+  '';
+
   meta = {
     description = "Tool for exploring each layer in a docker image";
     mainProgram = "dive";
