From: "Connor Meehan" <connorgm@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zinit: Fixes missing man pages
Date: Mon, 20 May 2024 03:16:55 +0000
Message-ID: <313045.patch.651e55cbe0d0@nixpkgs.nixlore.dev>
In-Reply-To: <313045@nixpkgs.nixlore.dev>
References: <313045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313045/commits/651e55cbe0d069c23e825036a4368a28391b7294
X-GitHub-Login: connorgmeehan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zinit/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/shells/zsh/zinit/default.nix b/pkgs/shells/zsh/zinit/default.nix
index c226b5565451..b94619bff7ce 100644
--- a/pkgs/shells/zsh/zinit/default.nix
+++ b/pkgs/shells/zsh/zinit/default.nix
@@ -24,6 +24,8 @@ stdenvNoCC.mkDerivation rec {
     install -m0644 zinit{,-side,-install,-autoload}.zsh "$outdir"
     install -m0755 share/git-process-output.zsh "$outdir"
 
+    installManPage doc/zinit.1
+
     # Zplugin autocompletion
     installShellCompletion --zsh _zinit
 
