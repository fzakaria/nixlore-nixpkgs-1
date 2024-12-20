From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxcfs: fix cross compilation
Date: Fri, 20 Dec 2024 16:10:00 +0000
Message-ID: <366861.patch.80bef76b79eb@nixpkgs.nixlore.dev>
In-Reply-To: <366861@nixpkgs.nixlore.dev>
References: <366861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366861/commits/80bef76b79ebc9c20c9bda02693944fa0f12652d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3ad5810cd2c526e23f2e942b956151fc70afe15a)
---
 pkgs/by-name/lx/lxcfs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lx/lxcfs/package.nix b/pkgs/by-name/lx/lxcfs/package.nix
index 5082bc395136..10a678fc63d2 100644
--- a/pkgs/by-name/lx/lxcfs/package.nix
+++ b/pkgs/by-name/lx/lxcfs/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     help2man
     makeWrapper
     ninja
-    (python3.withPackages (p: [ p.jinja2 ]))
+    (python3.pythonOnBuildForHost.withPackages (p: [ p.jinja2 ]))
     pkg-config
   ];
   buildInputs = [ fuse3 ];
