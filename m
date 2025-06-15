From: "Ninjackson" <84806918+NinjacksonXV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] docker: use new shell completions
Date: Sun, 15 Jun 2025 21:35:27 +0000
Message-ID: <417067.patch.ac8ed96d16fe@nixpkgs.nixlore.dev>
In-Reply-To: <417067@nixpkgs.nixlore.dev>
References: <417067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417067/commits/ac8ed96d16fe140a622336a1a3e75239c69f62c0
X-GitHub-Login: ninjack-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index fd980618de81..92e2ba9d8b09 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -332,9 +332,10 @@ rec {
           ''
           + ''
             # completion (cli)
-            installShellCompletion --bash ./contrib/completion/bash/docker
-            installShellCompletion --fish ./contrib/completion/fish/docker.fish
-            installShellCompletion --zsh  ./contrib/completion/zsh/_docker
+            installShellCompletion --cmd docker \
+              --bash <($out/bin/docker completion bash) \
+              --fish <($out/bin/docker completion fish) \
+              --zsh <($out/bin/docker completion zsh) 
           '';
 
         passthru = {
