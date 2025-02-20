From: "Daphne Preston-Kendal" <github@dpk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/sc/scheme48/package.nix
Date: Thu, 20 Feb 2025 12:02:32 +0000
Message-ID: <383638.patch.d9a4f533e8b7@nixpkgs.nixlore.dev>
In-Reply-To: <383638@nixpkgs.nixlore.dev>
References: <383638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383638/commits/d9a4f533e8b7e7e1189e8472f2051d12c92339aa
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 pkgs/by-name/sc/scheme48/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sc/scheme48/package.nix b/pkgs/by-name/sc/scheme48/package.nix
index a1bcb9b04b52..e7a993354470 100644
--- a/pkgs/by-name/sc/scheme48/package.nix
+++ b/pkgs/by-name/sc/scheme48/package.nix
@@ -31,7 +31,9 @@ stdenv.mkDerivation rec {
   # tex2page, and probably other things for which there is no nixpkgs
   # derivation available
   buildPhase = ''
+    runHook preBuild
     make vm image libscheme48 script-interpreter go
+    runHook postBuild
   '';
   installTargets = "install-no-doc";
 
