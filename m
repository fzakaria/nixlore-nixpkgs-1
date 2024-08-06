From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] compress-drv: correct comment
Date: Tue, 06 Aug 2024 16:04:58 +0000
Message-ID: <332752.patch.0505523e987e@nixpkgs.nixlore.dev>
In-Reply-To: <332752@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752/commits/0505523e987e9c2e2ad4a7690583f86c5485cabf
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/compress-drv/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
index b164fa76ada5..f1ace8c7a7aa 100644
--- a/pkgs/build-support/compress-drv/default.nix
+++ b/pkgs/build-support/compress-drv/default.nix
@@ -84,8 +84,7 @@ runCommand "${drv.name}-compressed"
   ''
     mkdir $out
 
-    # cannot use lndir here, because it also symlinks directories,
-    # which we do not need; we only need to symlink files.
+    # cannot use lndir here, because it stop recursing at symlinks that point to directories
     (cd ${drv}; find -L -type d -exec mkdir -p $out/{} ';')
     (cd ${drv}; find -L -type f -exec ln -s ${drv}/{} $out/{} ';')
 
