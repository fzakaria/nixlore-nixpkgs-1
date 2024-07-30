From: "tesnos6921" <7860497+tesnos6921@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remove postInstall
Date: Tue, 30 Jul 2024 02:04:31 +0000
Message-ID: <330995.patch.b763f5773ab1@nixpkgs.nixlore.dev>
In-Reply-To: <330995@nixpkgs.nixlore.dev>
References: <330995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330995/commits/b763f5773ab14b26166a1cf2ea4a8629d1415832
X-GitHub-Login: tesnos6921
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/headscale/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/servers/headscale/default.nix b/pkgs/servers/headscale/default.nix
index 8bb5a1eef31b..2ded5fddadd9 100644
--- a/pkgs/servers/headscale/default.nix
+++ b/pkgs/servers/headscale/default.nix
@@ -30,13 +30,6 @@ buildGoModule rec {
 
   tags = ["ts2019"];
 
-  postInstall = ''
-    installShellCompletion --cmd headscale \
-      --bash <($out/bin/headscale completion bash) \
-      --fish <($out/bin/headscale completion fish) \
-      --zsh <($out/bin/headscale completion zsh)
-  '';
-
   passthru.tests = { inherit (nixosTests) headscale; };
 
   meta = with lib; {
