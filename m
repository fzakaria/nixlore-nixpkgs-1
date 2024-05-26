From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: Enable updateAutotoolsGnuConfigScriptsHook
Date: Sun, 26 May 2024 15:46:13 +0000
Message-ID: <313496.rc1615252465@nixpkgs.nixlore.dev>
In-Reply-To: <313496.patch.846de80d1cc8@nixpkgs.nixlore.dev>
References: <313496@nixpkgs.nixlore.dev> <313496.patch.846de80d1cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313496#discussion_r1615252465
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/xz/default.nix b/pkgs/tools/compression/xz/default.nix
> @@ -29,6 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
>    enableParallelBuilding = true;
>    doCheck = true;
>  
> +  postPatch = ''
> +    # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
> +    substituteInPlace ./build-aux/config.guess --replace-fail /usr/bin/uname uname
> +  '';

```suggestion
  # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
  postPatch = ''
    substituteInPlace ./build-aux/config.guess --replace-fail /usr/bin/uname uname
  '';
```
