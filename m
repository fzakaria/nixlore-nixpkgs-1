From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jcli: modernize
Date: Thu, 16 Jan 2025 15:08:52 +0000
Message-ID: <374325.patch.dfb1fdf35f63@nixpkgs.nixlore.dev>
In-Reply-To: <374325@nixpkgs.nixlore.dev>
References: <374325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374325/commits/dfb1fdf35f6382b2cc261248d6af44dd4df56e5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jc/jcli/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/jc/jcli/package.nix b/pkgs/by-name/jc/jcli/package.nix
index 1aa9731b5bd3..8d542ff949d5 100644
--- a/pkgs/by-name/jc/jcli/package.nix
+++ b/pkgs/by-name/jc/jcli/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildGoModule,
+  buildPackages,
   fetchFromGitHub,
   installShellFiles,
 }:
@@ -30,21 +31,27 @@ buildGoModule rec {
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall =
+    let
+      jcliBin =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out"
+        else
+          lib.getBin buildPackages.jcli;
+    in
     ''
       mv $out/bin/{jenkins-cli,jcli}
-    ''
-    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+
       installShellCompletion --cmd jcli \
-        --bash <($out/bin/jcli completion --type bash) \
-        --fish <($out/bin/jcli completion --type fish) \
-        --zsh <($out/bin/jcli completion --type zsh)
+        --bash <(${jcliBin}/bin/jcli completion --type bash) \
+        --fish <(${jcliBin}/bin/jcli completion --type fish) \
+        --zsh <(${jcliBin}/bin/jcli completion --type zsh)
     '';
 
   meta = {
     description = "Jenkins CLI allows you to manage your Jenkins in an easy way";
     mainProgram = "jcli";
     homepage = "https://github.com/jenkins-zh/jenkins-cli";
-    changelog = "https://github.com/jenkins-zh/jenkins-cli/releases/tag/${src.tag}";
+    changelog = "https://github.com/jenkins-zh/jenkins-cli/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sikmir ];
   };
