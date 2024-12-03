From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kind: enable doCheck
Date: Tue, 03 Dec 2024 14:30:38 +0000
Message-ID: <361466.patch.04b0485fd09e@nixpkgs.nixlore.dev>
In-Reply-To: <361466@nixpkgs.nixlore.dev>
References: <361466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361466/commits/04b0485fd09e7b65df0f91b49bc1b126e8f5d547
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabled in #94632, however now succeeded
---
 pkgs/by-name/ki/kind/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ki/kind/package.nix b/pkgs/by-name/ki/kind/package.nix
index 239ecdcf1d6b..43dc0bef27d8 100644
--- a/pkgs/by-name/ki/kind/package.nix
+++ b/pkgs/by-name/ki/kind/package.nix
@@ -26,8 +26,6 @@ buildGoModule rec {
 
   ldflags = [ "-s" "-w" ];
 
-  doCheck = false;
-
   postInstall = ''
     installShellCompletion --cmd kind \
       --bash <($out/bin/kind completion bash) \
