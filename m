From: "Valentin Brandl" <mail@vbrandl.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] install shell completions for `tea`
Date: Thu, 15 Aug 2024 12:37:20 +0000
Message-ID: <334848.patch.b89e2a797dbe@nixpkgs.nixlore.dev>
In-Reply-To: <334848@nixpkgs.nixlore.dev>
References: <334848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334848/commits/b89e2a797dbeb4a88aed2ee8cecaca11e793ba74
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tea/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/te/tea/package.nix b/pkgs/by-name/te/tea/package.nix
index 8ca3ebe7c6e6..f9d895102b8e 100644
--- a/pkgs/by-name/te/tea/package.nix
+++ b/pkgs/by-name/te/tea/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitea,
+  installShellFiles,
 }:
 
 buildGoModule rec {
@@ -28,4 +29,16 @@ buildGoModule rec {
     ];
     mainProgram = "tea";
   };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd tea \
+      --bash <($out/bin/tea completion bash) \
+      --fish <($out/bin/tea completion fish) \
+      --zsh <($out/bin/tea completion zsh)
+
+    mkdir $out/share/powershell/ -p
+    $out/bin/tea completion pwsh > $out/share/powershell/tea.Completion.ps1
+  '';
 }
