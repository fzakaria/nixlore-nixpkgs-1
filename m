From: "Kyle Carberry" <kyle@carberry.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coder: fix build failure with shell completion
Date: Wed, 31 Jul 2024 16:18:59 +0000
Message-ID: <331329.patch.f927715160d2@nixpkgs.nixlore.dev>
In-Reply-To: <331329@nixpkgs.nixlore.dev>
References: <331329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331329/commits/f927715160d24559212cac7084c8bb3dee270445
X-GitHub-Login: kylecarbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Kyle Carberry <kyle@carberry.com>
---
 pkgs/development/tools/coder/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
index bef9cdaa6cc8..2544a530a72f 100644
--- a/pkgs/development/tools/coder/default.nix
+++ b/pkgs/development/tools/coder/default.nix
@@ -83,11 +83,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   postInstall = ''
-    installShellCompletion --cmd coder \
-      --bash <($out/bin/coder completion bash) \
-      --fish <($out/bin/coder completion fish) \
-      --zsh <($out/bin/coder completion zsh)
-
     wrapProgram $out/bin/coder \
       --prefix PATH : ${lib.makeBinPath [ terraform ]}
   '';
