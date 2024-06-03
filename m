From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mueval: remove check
Date: Mon, 03 Jun 2024 12:45:46 +0000
Message-ID: <316900.patch.b83149c3c3e0@nixpkgs.nixlore.dev>
In-Reply-To: <316900@nixpkgs.nixlore.dev>
References: <316900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316900/commits/b83149c3c3e00a34b506a56072c6b88099566c39
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes the check introduced in https://github.com/NixOS/nixpkgs/pull/301484
as it fails too often on resource-constrained machines.

(cherry picked from commit 35d3f8e1c2bd446752014833a695b53c8d8d235f)
---
 pkgs/development/tools/haskell/mueval/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/tools/haskell/mueval/default.nix b/pkgs/development/tools/haskell/mueval/default.nix
index 48144b038c98..f763c69c3737 100644
--- a/pkgs/development/tools/haskell/mueval/default.nix
+++ b/pkgs/development/tools/haskell/mueval/default.nix
@@ -29,12 +29,6 @@ in stdenv.mkDerivation {
     runHook postBuild
   '';
 
-  doCheck = true;
-
-  checkPhase = ''
-    [[ $($out/bin/mueval -e 42) == 42 ]]
-  '';
-
   passthru = { inherit defaultPkgs; };
   meta.mainProgram = "mueval";
 }
