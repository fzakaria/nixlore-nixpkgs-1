From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Try
Date: Tue, 10 Sep 2024 17:51:05 +0000
Message-ID: <341067.patch.a6bed593ee26@nixpkgs.nixlore.dev>
In-Reply-To: <341067@nixpkgs.nixlore.dev>
References: <341067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341067/commits/a6bed593ee260bd1bcec345c42bb2a65ec158c8d
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/splice.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index fad0f1cc711a..523c9fa76d54 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -14,8 +14,7 @@
 # For performance reasons, rather than uniformally splice in all cases, we only
 # do so when `pkgs` and `buildPackages` are distinct. The `actuallySplice`
 # parameter there the boolean value of that equality check.
-lib: pkgs: actuallySplice:
-
+lib:
 let
   inherit (lib)
     attrByPath
@@ -31,7 +30,10 @@ let
     optionalAttrs
     splitString
     ;
+in
+pkgs: actuallySplice:
 
+let
   spliceReal =
     { pkgsBuildBuild
     , pkgsBuildHost
