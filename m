From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Fri, 19 Jan 2024 00:58:03 +0000
Message-ID: <278108.rc1458160073@nixpkgs.nixlore.dev>
In-Reply-To: <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev> <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#discussion_r1458160073
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunacy/package.nix b/pkgs/by-name/lu/lunacy/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper $out/lib/lunacy/Lunacy $out/bin/${finalAttrs.pname} \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
> +        icu
> +        openssl
> +      ]}

```suggestion
  postFixup = ''
    mkdir $out/bin
    ln -s ../lib/lunacy/Lunacy $out/bin/${finalAttrs.pname} # or $out/bin/lunacy or whatever.
  ''
```

then you need to add:
```nix
appendRunpaths = map (pkg: (lib.getLib pkg) + "/lib") [ icu openssl stdenv.cc.libc stdenv.cc.cc ];
```
[somewhere](https://github.com/NixOS/nixpkgs/pull/278108/files#r1458251599). that will tell autopatchElf to add an rpath to all the libraries. autopatchElf also looks in the `runtimeDependencies` array but only applies it to executables which won't work when the `dlopen` happens in a shared library.
