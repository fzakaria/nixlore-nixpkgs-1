From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wget: fix build on sandboxed Darwin
Date: Sun, 22 Sep 2024 22:08:45 +0000
Message-ID: <343815.patch.57861b152879@nixpkgs.nixlore.dev>
In-Reply-To: <343815@nixpkgs.nixlore.dev>
References: <343815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343815/commits/57861b1528791b060812eac6dd62cd916c2bf33b
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests depend on local network access:
https://gist.github.com/al3xtjames/3b16d74fa83094d34764ceca36f9ebec
---
 pkgs/tools/networking/wget/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/wget/default.nix b/pkgs/tools/networking/wget/default.nix
index 0fbdd80332be..f2681f2a39fa 100644
--- a/pkgs/tools/networking/wget/default.nix
+++ b/pkgs/tools/networking/wget/default.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
     "--without-included-regex"
   ];
 
+  __darwinAllowLocalNetworking = true;
   doCheck = true;
   preCheck = ''
     patchShebangs tests fuzz
