From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: Enable updateAutotoolsGnuConfigScriptsHook
Date: Sun, 26 May 2024 15:43:57 +0000
Message-ID: <313496.rc1615249997@nixpkgs.nixlore.dev>
In-Reply-To: <313496.patch.846de80d1cc8@nixpkgs.nixlore.dev>
References: <313496@nixpkgs.nixlore.dev> <313496.patch.846de80d1cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313496#discussion_r1615249997
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gnum4/default.nix b/pkgs/development/tools/misc/gnum4/default.nix
> @@ -16,12 +16,16 @@ stdenv.mkDerivation rec {
>  
>    # https://gitweb.gentoo.org/repo/gentoo.git/tree/sys-devel/m4/m4-1.4.19-r1.ebuild
>    patches = lib.optional stdenv.hostPlatform.isLoongArch64 ./loong-fix-build.patch;
> -  postPatch = if stdenv.hostPlatform.isLoongArch64 then ''
> +  postPatch = ''
> +    # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion

```suggestion
  # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
  postPatch = ''
```
