From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] erigon: fix tags
Date: Fri, 29 Nov 2024 03:04:24 +0000
Message-ID: <360030.patch.4b39e819bfe4@nixpkgs.nixlore.dev>
In-Reply-To: <360030@nixpkgs.nixlore.dev>
References: <360030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360030/commits/4b39e819bfe4c9531e94c261031fcb110dc617a1
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tags` should be specified as a list of elements to form `-tags=e1,e2`,
not the `-tags=e1,e2` flag string itself.
---
 pkgs/by-name/er/erigon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/er/erigon/package.nix b/pkgs/by-name/er/erigon/package.nix
index e8e5efd2452e..bf65a3dce21b 100644
--- a/pkgs/by-name/er/erigon/package.nix
+++ b/pkgs/by-name/er/erigon/package.nix
@@ -40,7 +40,7 @@ buildGoModule {
   # Enabling silkworm also breaks the build as it requires dynamically linked libraries.
   # If we need it in the future, we should consider packaging silkworm and silkworm-go
   # as depenedencies explicitly.
-  tags = "-tags=nosqlite,noboltdb,nosilkworm";
+  tags = [ "nosqlite" "noboltdb" "nosilkworm" ];
 
   passthru.updateScript = nix-update-script { };
 
