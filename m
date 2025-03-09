From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] amber-lang: generate bash completion
Date: Sun, 09 Mar 2025 11:13:08 +0000
Message-ID: <388412.patch.5ddda189833e@nixpkgs.nixlore.dev>
In-Reply-To: <388412@nixpkgs.nixlore.dev>
References: <388412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388412/commits/5ddda189833ede47b7f64e3095c8fbd3f0c8c917
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amber-lang/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
index 45b7e19cc14b..13a669ddd26c 100644
--- a/pkgs/by-name/am/amber-lang/package.nix
+++ b/pkgs/by-name/am/amber-lang/package.nix
@@ -5,6 +5,8 @@
   bc,
   util-linux,
   makeWrapper,
+  installShellFiles,
+  stdenv,
   runCommand,
   amber-lang,
   nix-update-script,
@@ -29,7 +31,10 @@ rustPlatform.buildRustPackage rec {
       --replace-fail 'Command::new("/usr/bin/env")' 'Command::new("env")'
   '';
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
 
   nativeCheckInputs = [
     bc
@@ -43,9 +48,14 @@ rustPlatform.buildRustPackage rec {
     "--skip=tests::formatter::all_exist"
   ];
 
-  postInstall = ''
-    wrapProgram "$out/bin/amber" --prefix PATH : "${lib.makeBinPath [ bc ]}"
-  '';
+  postInstall =
+    ''
+      wrapProgram "$out/bin/amber" --prefix PATH : "${lib.makeBinPath [ bc ]}"
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd amber \
+        --bash <($out/bin/amber completion)
+    '';
 
   passthru = {
     updateScript = nix-update-script { };
