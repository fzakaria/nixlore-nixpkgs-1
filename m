From: "Jan Moeller" <jan.moeller0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stern: add fish completion support
Date: Fri, 24 May 2024 19:52:38 +0000
Message-ID: <314359.patch.a89f3439c53c@nixpkgs.nixlore.dev>
In-Reply-To: <314359@nixpkgs.nixlore.dev>
References: <314359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314359/commits/a89f3439c53cd07a4d5dbbac85bb0aae48709036
X-GitHub-Login: croissong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/stern/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/stern/default.nix b/pkgs/applications/networking/cluster/stern/default.nix
index b2a54862c1ed..eeacf4c0fe3a 100644
--- a/pkgs/applications/networking/cluster/stern/default.nix
+++ b/pkgs/applications/networking/cluster/stern/default.nix
@@ -23,7 +23,7 @@ buildGoModule rec {
     stern = if stdenv.buildPlatform.canExecute stdenv.hostPlatform then "$out" else buildPackages.stern;
   in
     ''
-      for shell in bash zsh; do
+      for shell in bash zsh fish; do
         ${stern}/bin/stern --completion $shell > stern.$shell
         installShellCompletion stern.$shell
       done
