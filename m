From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] tests.cross: remove `__attrsFailEvaluation`
Date: Fri, 09 May 2025 20:00:34 +0000
Message-ID: <405702.patch.72a87bc217f5@nixpkgs.nixlore.dev>
In-Reply-To: <405702@nixpkgs.nixlore.dev>
References: <405702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405702/commits/72a87bc217f5b673f3f488d78b634c368aef99b9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These attrs do not currently fail eval
---
 pkgs/test/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index dfeeef7fcf4f..cb46583f9c1e 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -138,9 +138,7 @@ with pkgs;
 
   ld-library-path = callPackage ./ld-library-path { };
 
-  cross = callPackage ./cross { } // {
-    __attrsFailEvaluation = true;
-  };
+  cross = callPackage ./cross { };
 
   php = recurseIntoAttrs (callPackages ./php { });
 
