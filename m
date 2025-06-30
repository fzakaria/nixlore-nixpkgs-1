From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-python: drop lib-tests
Date: Mon, 30 Jun 2025 08:33:16 +0000
Message-ID: <421184.patch.26883105e58d@nixpkgs.nixlore.dev>
In-Reply-To: <421184@nixpkgs.nixlore.dev>
References: <421184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421184/commits/26883105e58d1fa0c689350eff7a15f7755194cb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is unclear why these were added in the first place and now with Nix
2.3 getting its vulnerable mark it has become a nuisance.

(cherry picked from commit 22c3b2e39ff1e2b112319418450c1874103e20ae)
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
