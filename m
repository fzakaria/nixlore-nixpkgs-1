From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: Fix broken parameter forwarding in lib tests
Date: Mon, 10 Jun 2024 00:34:49 +0000
Message-ID: <318654.patch.51dc2d798f1f@nixpkgs.nixlore.dev>
In-Reply-To: <318654@nixpkgs.nixlore.dev>
References: <318654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318654/commits/51dc2d798f1fa3d8ff781f14f069a82ae903ffc8
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke Lix's use of the nixpkgs lib tests for regressions in Lix.

https://github.com/NixOS/nixpkgs/issues/272591#issuecomment-2156922537
---
 lib/tests/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index 1447e8817091..5385cf835fa0 100644
--- a/lib/tests/release.nix
+++ b/lib/tests/release.nix
@@ -24,7 +24,7 @@ in
       #
       #   https://github.com/NixOS/nixpkgs/issues/272591
       #
-      [(import ../../pkgs/test/release {})]
+      [(import ../../pkgs/test/release { inherit pkgs nix lib; })]
     ;
 
   }
