From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "diffoscope: disable another broken test"
Date: Thu, 01 Aug 2024 09:14:21 +0000
Message-ID: <331487.patch.b94f1f7a5ea9@nixpkgs.nixlore.dev>
In-Reply-To: <331487@nixpkgs.nixlore.dev>
References: <331487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331487/commits/b94f1f7a5ea97b5d4b919e5d6a4687ab38252f82
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 9eae9c20350ad5b133bdfd63d27a2029a5734a79.

No longer needed since commit adbceb5fab05025e3e8af539ee4cf157fb7ae7cf
("diffoscope: 271 -> 273").

Manually resolved conflict due to commit
5cf0c470cb5d735a5c3aa82b4faf7d213d8c3958 ("diffoscope: apply nixfmt").
---
 pkgs/tools/misc/diffoscope/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
index 8162a60d558c..a61e7329ebb1 100644
--- a/pkgs/tools/misc/diffoscope/default.nix
+++ b/pkgs/tools/misc/diffoscope/default.nix
@@ -270,8 +270,6 @@ python.pkgs.buildPythonApplication rec {
 
       # Fails because it fails to determine llvm version
       "test_item3_deflate_llvm_bitcode"
-      # Fails ever since an update to imagemagick
-      "test_has_visuals"
     ]
     ++ lib.optionals stdenv.isDarwin [
       # Disable flaky tests on Darwin
