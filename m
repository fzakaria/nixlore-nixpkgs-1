From: "Tillmann Gaida" <tillmann.gaida@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: use new completions
Date: Mon, 10 Mar 2025 19:19:19 +0000
Message-ID: <388788.patch.d6e444b75e5d@nixpkgs.nixlore.dev>
In-Reply-To: <388788@nixpkgs.nixlore.dev>
References: <388788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388788/commits/d6e444b75e5d1e16ab6e4b35f8fe3481893b6cc0
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The completions were taken from https://github.com/docker/cli/tree/master/contrib/completion

Looking at recent PRs, it looks like these files are no longer being updated and instead everything is based on `docker completion`.

This is consistent with the manual: https://github.com/docker/docs/blob/main/content/manuals/engine/cli/completion.md
---
 pkgs/applications/virtualization/docker/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 7da73350e68d..a17b3d30e6e0 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -239,9 +239,9 @@ rec {
       ln -s ${moby}/etc/systemd/system/docker.socket $out/etc/systemd/system/docker.socket
     '' + ''
       # completion (cli)
-      installShellCompletion --bash ./contrib/completion/bash/docker
-      installShellCompletion --fish ./contrib/completion/fish/docker.fish
-      installShellCompletion --zsh  ./contrib/completion/zsh/_docker
+      installShellCompletion --bash --name docker <($out/bin/docker completion bash)
+      installShellCompletion --fish --name docker.fish <($out/bin/docker completion fish)
+      installShellCompletion --zsh --name _docker <($out/bin/docker completion zsh)
     '';
 
     passthru = {
