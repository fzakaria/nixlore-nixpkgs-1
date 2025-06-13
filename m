From: "Jose Lane" <dariankline@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: fix missing std document
Date: Fri, 13 Jun 2025 14:33:51 +0000
Message-ID: <416463.patch.79bdd4787db1@nixpkgs.nixlore.dev>
In-Reply-To: <416463@nixpkgs.nixlore.dev>
References: <416463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416463/commits/79bdd4787db1aa8b7a941b6d956619b2143784d9
X-GitHub-Login: Forist2034
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 263feaa61704..d7502bc75809 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -217,9 +217,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ optionals stdenv.targetPlatform.isMusl [
       "${setTarget}.musl-root=${pkgsBuildTarget.targetPackages.stdenv.cc.libc}"
     ]
-    ++ optionals stdenv.targetPlatform.rust.isNoStdTarget [
-      "--disable-docs"
-    ]
+    ++ (if stdenv.targetPlatform.rust.isNoStdTarget then [ "--disable-docs" ] else [ "--enable-docs" ])
     ++ optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
       # https://github.com/rust-lang/rust/issues/92173
       "--set rust.jemalloc"
