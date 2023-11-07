From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildGoModule: symlink vendor instead of copying
Date: Tue, 07 Nov 2023 15:10:33 +0000
Message-ID: <266075.patch.eefb5df82c40@nixpkgs.nixlore.dev>
In-Reply-To: <266075@nixpkgs.nixlore.dev>
References: <266075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266075/commits/eefb5df82c4046e9a1c89ac97e3ab48f59795fd0
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go doesn't need to modify this and not having to copy it, increase build time quite a bit
---
 pkgs/build-support/go/module.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 09b43063fb96..e925e11387fe 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -167,7 +167,7 @@ let
         export GOPROXY=file://${goModules}
       '' else ''
         rm -rf vendor
-        cp -r --reflink=auto ${goModules} vendor
+        ln -s ${goModules} vendor
       ''}
     '' + ''
 
