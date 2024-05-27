From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] llvm: Alway disable hardening `trivialautovarinit`
Date: Mon, 27 May 2024 19:30:54 +0000
Message-ID: <315170.patch.0fe5ab26b919@nixpkgs.nixlore.dev>
In-Reply-To: <315170@nixpkgs.nixlore.dev>
References: <315170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315170/commits/0fe5ab26b9190f825dd6999ab6be84ec95a624ad
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old code basically did just taht, this is simpler.
---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 5c99a232ef15..b410721ca450 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -527,6 +527,8 @@ stdenv.mkDerivation (
 
     checkTarget = "check-all";
 
+    hardeningDisable = [ "trivialautovarinit" ];
+
     # For the update script:
     passthru.monorepoSrc = monorepoSrc;
 
@@ -657,7 +659,4 @@ stdenv.mkDerivation (
         check_version patch ${patch}
       '';
   }
-  // lib.optionalAttrs (
-    lib.versionOlder release_version "17" || lib.versionAtLeast release_version "18"
-  ) { hardeningDisable = [ "trivialautovarinit" ]; }
 )
