From: "Caleb Norton" <n0603919@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magic-wormhole: install shell completions
Date: Fri, 06 Jun 2025 06:18:22 +0000
Message-ID: <414436.patch.2471690107a2@nixpkgs.nixlore.dev>
In-Reply-To: <414436@nixpkgs.nixlore.dev>
References: <414436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414436/commits/2471690107a218bb896b6dd833647a162414b89f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 57460ca0ca1fd32ffe43cf394aad6401069c733a)
---
 .../python-modules/magic-wormhole/default.nix            | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/magic-wormhole/default.nix b/pkgs/development/python-modules/magic-wormhole/default.nix
index 71be18913927..d4cc8603e4cf 100644
--- a/pkgs/development/python-modules/magic-wormhole/default.nix
+++ b/pkgs/development/python-modules/magic-wormhole/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  installShellFiles,
 
   # build-system
   setuptools,
@@ -88,6 +89,10 @@ buildPythonPackage rec {
     dilation = [ noiseprotocol ];
   };
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   nativeCheckInputs =
     [
       magic-wormhole-mailbox-server
@@ -101,6 +106,10 @@ buildPythonPackage rec {
 
   postInstall = ''
     install -Dm644 docs/wormhole.1 $out/share/man/man1/wormhole.1
+    installShellCompletion --cmd ${meta.mainProgram} \
+      --bash wormhole_complete.bash \
+      --fish wormhole_complete.fish \
+      --zsh wormhole_complete.zsh
   '';
 
   meta = {
