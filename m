From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roadrunner: fix postInstall phase
Date: Mon, 30 Sep 2024 17:29:28 +0000
Message-ID: <345557.patch.4772ab4bc114@nixpkgs.nixlore.dev>
In-Reply-To: <345557@nixpkgs.nixlore.dev>
References: <345557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345557/commits/4772ab4bc114e19f2e4e88b150622eb4aab92983
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/roadrunner/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/roadrunner/default.nix b/pkgs/servers/roadrunner/default.nix
index 531dfb9b7ee5..bfe716b5aa51 100644
--- a/pkgs/servers/roadrunner/default.nix
+++ b/pkgs/servers/roadrunner/default.nix
@@ -30,8 +30,8 @@ buildGoModule rec {
   postInstall = ''
     installShellCompletion --cmd rr \
       --bash <($out/bin/rr completion bash) \
-      --zsh <($out/bin/rr zsh) \
-      --fish <($out/bin/rr fish)
+      --zsh <($out/bin/rr completion zsh) \
+      --fish <($out/bin/rr completion fish)
   '';
 
   postPatch = ''
