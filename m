From: "s3igo" <85787242+s3igo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ghq: make shell completion installation more idiomatic
Date: Sun, 20 Apr 2025 04:41:06 +0000
Message-ID: <400256.patch.966d97c06a5f@nixpkgs.nixlore.dev>
In-Reply-To: <400256@nixpkgs.nixlore.dev>
References: <400256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400256/commits/966d97c06a5f7577986c2cd89f7c380048b02928
X-GitHub-Login: s3igo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghq/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghq/package.nix b/pkgs/by-name/gh/ghq/package.nix
index e644d316f253..9074e46370d3 100644
--- a/pkgs/by-name/gh/ghq/package.nix
+++ b/pkgs/by-name/gh/ghq/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
   testers,
   nix-update-script,
   ghq,
@@ -26,9 +27,12 @@ buildGoModule rec {
     "-X=main.Version=${version}"
   ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
   postInstall = ''
-    install -m 444 -D ${src}/misc/zsh/_ghq $out/share/zsh/site-functions/_ghq
-    install -m 444 -D ${src}/misc/bash/_ghq $out/share/bash-completion/completions/_ghq
+    installShellCompletion \
+      --bash $src/misc/bash/_ghq \
+      --zsh $src/misc/zsh/_ghq
   '';
 
   passthru = {
