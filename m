From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rpy2: enable darwin tests doCheck = true
Date: Fri, 04 Jul 2025 19:14:27 +0000
Message-ID: <422491.patch.10c8d43c3d4f@nixpkgs.nixlore.dev>
In-Reply-To: <422491@nixpkgs.nixlore.dev>
References: <422491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422491/commits/10c8d43c3d4f97ece5af220114c215618b3e3214
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rpy2/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/rpy2/default.nix b/pkgs/development/python-modules/rpy2/default.nix
index abcf10c3cf36..326604d6bafa 100644
--- a/pkgs/development/python-modules/rpy2/default.nix
+++ b/pkgs/development/python-modules/rpy2/default.nix
@@ -89,8 +89,6 @@ buildPythonPackage rec {
     simplegeneric
   ];
 
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
   # https://github.com/rpy2/rpy2/issues/1111
   disabledTests = [
     "test_parse_incomplete_error"
