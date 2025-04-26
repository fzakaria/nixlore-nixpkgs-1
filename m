From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openbao: Install bash shell completions
Date: Sat, 26 Apr 2025 15:24:49 +0000
Message-ID: <402063.patch.3952f1a06eb6@nixpkgs.nixlore.dev>
In-Reply-To: <402063@nixpkgs.nixlore.dev>
References: <402063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402063/commits/3952f1a06eb6ef8c46b6e5ed84a918ec9cd7917c
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
index ab59f23068a4..a66e487207dd 100644
--- a/pkgs/by-name/op/openbao/package.nix
+++ b/pkgs/by-name/op/openbao/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildGoModule,
   go_1_24,
+  installShellFiles,
   versionCheckHook,
   nix-update-script,
   nixosTests,
@@ -43,8 +44,15 @@ buildGoModule.override { go = go_1_24; } (finalAttrs: {
     cp -r --no-preserve=mode ${finalAttrs.passthru.ui} http/web_ui
   '';
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   postInstall = ''
     mv $out/bin/openbao $out/bin/bao
+
+    # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/bash.go#L8
+    installShellCompletion --bash --name bao <(echo complete -C "$out/bin/bao" bao)
   '';
 
   nativeInstallCheckInputs = [
