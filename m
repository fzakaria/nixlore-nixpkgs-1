From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc: disable on powerpc64le
Date: Sun, 21 Jan 2024 13:54:14 +0000
Message-ID: <282591.patch.8f74a13bf534@nixpkgs.nixlore.dev>
In-Reply-To: <282591@nixpkgs.nixlore.dev>
References: <282591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282591/commits/8f74a13bf534f8809aa1dc765677d6e039d1fd74
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first step of bootstrapping ghc on powerpc64le uses an ancient
ghc-8.6.5 binary which never worked very well and has always
segfaulted part of the time.  Unfortunately of late something in
newer Linux kernels, or maybe glibcs, or maybe something else is
causing it to segfault 100% of the time for me.

Sadly this means we can no longer build GHC on nixpkgs.  IMHO, long
term it just isn't sustainable for us to support compilers that
don't have either a bootstrap path from C/C++ or else a solid
self-cross-compilation-from-x86 bootstrap path.  I think we need to
wait for GHC to get the latter.

Also, recently people have been spraying ShellCheck far and wide
with wild abandon, which means that deliberately breaking GHC on
powerpc64le is the most straighforward way to get nixpkgs to skip
these ShellChecks (which of course need GHC).

So... this commit actually is necessary now in order to build the
NixOS installer.
---
 pkgs/development/compilers/ghc/8.6.5-binary.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/ghc/8.6.5-binary.nix b/pkgs/development/compilers/ghc/8.6.5-binary.nix
index 5f9d6c824d42..1d5b62ff0ff8 100644
--- a/pkgs/development/compilers/ghc/8.6.5-binary.nix
+++ b/pkgs/development/compilers/ghc/8.6.5-binary.nix
@@ -220,7 +220,6 @@ stdenv.mkDerivation rec {
       "x86_64-linux"
       "i686-linux"
       "x86_64-darwin"
-      "powerpc64le-linux"
     ];
     # build segfaults, use ghc8102Binary which has proper musl support instead
     broken = stdenv.hostPlatform.isMusl;
