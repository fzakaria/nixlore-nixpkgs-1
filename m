From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] chafa: install fish completion
Date: Sun, 06 Jul 2025 13:02:22 +0000
Message-ID: <422935.patch.90e5e292e22f@nixpkgs.nixlore.dev>
In-Reply-To: <422935@nixpkgs.nixlore.dev>
References: <422935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422935/commits/90e5e292e22f392b7101c9a06462b6ba7f6d0a9a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ab937387f1685a16e94f9c7aca31c2c3f599375b)
---
 pkgs/by-name/ch/chafa/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chafa/package.nix b/pkgs/by-name/ch/chafa/package.nix
index 97e286ff7b84..3311a8099cee 100644
--- a/pkgs/by-name/ch/chafa/package.nix
+++ b/pkgs/by-name/ch/chafa/package.nix
@@ -69,7 +69,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    installShellCompletion --cmd chafa tools/completions/zsh-completion.zsh
+    installShellCompletion --cmd chafa \
+      --fish tools/completions/fish-completion.fish \
+      --zsh tools/completions/zsh-completion.zsh
   '';
 
   meta = {
