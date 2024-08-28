From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] julia: set USE_SYSTEM_ZLIB
Date: Wed, 28 Aug 2024 18:41:35 +0000
Message-ID: <337997.patch.fd309d9b819b@nixpkgs.nixlore.dev>
In-Reply-To: <337997@nixpkgs.nixlore.dev>
References: <337997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337997/commits/fd309d9b819b254c8aa844acfede4e1c07618cba
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bundled libunwind still uses system zlib even without USE_SYSTEM_ZLIB
set, so instead make all libraries use system zlib

Reference: https://github.com/JuliaLang/julia/pull/55354
---
 pkgs/development/compilers/julia/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index e3360137ca74..7421f48c49cd 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation rec {
   makeFlags = [
     "prefix=$(out)"
     "USE_BINARYBUILDER=0"
+    "USE_SYSTEM_ZLIB=1"
   ] ++ lib.optionals stdenv.isx86_64 [
     # https://github.com/JuliaCI/julia-buildkite/blob/main/utilities/build_envs.sh
     "JULIA_CPU_TARGET=generic;sandybridge,-xsaveopt,clone_all;haswell,-rdrnd,base(1);x86-64-v4,-rdrnd,base(1)"
