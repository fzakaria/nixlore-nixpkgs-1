From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] precice: fix build
Date: Tue, 04 Feb 2025 08:15:20 +0000
Message-ID: <378870.c2633178187@nixpkgs.nixlore.dev>
In-Reply-To: <378870@nixpkgs.nixlore.dev>
References: <378870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378870#issuecomment-2633178187
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > alternatively apply the patch to use an unpinned boost [precice/precice@23788e9](https://github.com/precice/precice/commit/23788e9eeac49a2069e129a0cb1ac846e8cbeb9f)
>
> > alternatively apply the patch to use an unpinned boost [precice/precice@23788e9](https://github.com/precice/precice/commit/23788e9eeac49a2069e129a0cb1ac846e8cbeb9f)
>
> Thanks for the pointer ! I left a comment for now. Is that fine to you ?

pinning generally means it will not get unpinned. this package has a bunch of other cruft that can be removed so seems unlikely the pin will be remedied until it someone drops boost 186 or the package breaks.

other cruft
```diff
diff --git a/pkgs/by-name/pr/precice/package.nix b/pkgs/by-name/pr/precice/package.nix
index 2f5572a2eab7..ce55125b6d88 100644
--- a/pkgs/by-name/pr/precice/package.nix
+++ b/pkgs/by-name/pr/precice/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  gcc,
   boost,
   eigen,
   libxml2,
@@ -31,15 +30,8 @@ stdenv.mkDerivation rec {
     "-DPYTHON_INCLUDE_DIR=${python3}/include/${python3.libPrefix}"
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.hostPlatform.isDarwin [ "-D_GNU_SOURCE" ]
-    # libxml2-2.12 changed const qualifiers
-    ++ [ "-fpermissive" ]
-  );
-
   nativeBuildInputs = [
     cmake
-    gcc
     pkg-config
     python3
     python3.pkgs.numpy

```
