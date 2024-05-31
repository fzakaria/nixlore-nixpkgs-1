From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hurl: add shell completions
Date: Fri, 31 May 2024 14:31:00 +0000
Message-ID: <316173.patch.43b710215d00@nixpkgs.nixlore.dev>
In-Reply-To: <316173@nixpkgs.nixlore.dev>
References: <316173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316173/commits/43b710215d004d8f5b3a872ad1e8fa17879ce57f
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

they were introduced in 4.3
---
 pkgs/tools/networking/hurl/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/networking/hurl/default.nix b/pkgs/tools/networking/hurl/default.nix
index cd474a3e6f64..bb40d40896a7 100644
--- a/pkgs/tools/networking/hurl/default.nix
+++ b/pkgs/tools/networking/hurl/default.nix
@@ -39,6 +39,13 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     installManPage docs/manual/hurl.1 docs/manual/hurlfmt.1
+    installShellCompletion --cmd hurl \
+      --bash completions/hurl.bash \
+      --zsh completions/_hurl \
+      --fish completions/hurl.fish
+
+    installShellCompletion --cmd hurlfmt \
+      --zsh completions/_hurlfmt
   '';
 
   meta = with lib; {
