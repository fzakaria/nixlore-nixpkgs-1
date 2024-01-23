From: "Matthew Planchard" <msplanchard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use fakeroot for proot cmd in streamLayeredImage
Date: Tue, 23 Jan 2024 22:26:10 +0000
Message-ID: <283328.patch.f53893964c4d@nixpkgs.nixlore.dev>
In-Reply-To: <283328@nixpkgs.nixlore.dev>
References: <283328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283328/commits/f53893964c4daf3b16af3a998dc939badac6853d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #275705

(cherry picked from commit d538fefb62a2dc0e40235606bb02615b47d02583)
---
 pkgs/build-support/docker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 7218d67062e7..23e439c6c423 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -915,7 +915,7 @@ rec {
 
             mkdir $out
             ${if enableFakechroot then ''
-              proot -r $PWD/old_out ${bind-paths} --pwd=/ --root-id bash -c '
+              proot -r $PWD/old_out ${bind-paths} --pwd=/ fakeroot bash -c '
                 source $stdenv/setup
                 eval "$fakeRootCommands"
                 tar \
