From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-python: drop lib-tests
Date: Sun, 29 Jun 2025 14:23:24 +0000
Message-ID: <421005.patch.22c3b2e39ff1@nixpkgs.nixlore.dev>
In-Reply-To: <421005@nixpkgs.nixlore.dev>
References: <421005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421005/commits/22c3b2e39ff1e2b112319418450c1874103e20ae
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is unclear why these were added in the first place and now with Nix
2.3 getting its vulnerable mark it has become a nuisance.
---
 pkgs/top-level/release-python.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
index 06f235b3606c..5bce39ba5e0e 100644
--- a/pkgs/top-level/release-python.nix
+++ b/pkgs/top-level/release-python.nix
@@ -49,7 +49,7 @@ let
   );
 
   jobs = {
-    lib-tests = import ../../lib/tests/release.nix { inherit pkgs; };
+    # for pkgs.formats tests, which rely on remarshal
     pkgs-lib-tests = import ../pkgs-lib/tests { inherit pkgs; };
 
     tested = pkgs.releaseTools.aggregate {
