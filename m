From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brlcad: 7.34.2 -> 7.38.2
Date: Mon, 29 Jan 2024 15:27:06 +0000
Message-ID: <279705.rc1469765139@nixpkgs.nixlore.dev>
In-Reply-To: <279705.patch.1eca3fd31ccd@nixpkgs.nixlore.dev>
References: <279705@nixpkgs.nixlore.dev> <279705.patch.1eca3fd31ccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279705#discussion_r1469765139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/brlcad/default.nix b/pkgs/applications/graphics/brlcad/default.nix
> @@ -36,9 +38,21 @@ stdenv.mkDerivation rec {
> [...]
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    # Needed with GCC 12
> +    "-Wno-error=array-bounds"
> +  ];
> +
> +  postInstall = ''
> +    echo "----------------------------------------------------"
> +    patchelf --print-rpath "$out/bin/tclsh"

```
----------------------------------------------------
/build/source/build/lib::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::/nix/store/rq2hjvfgq2nvh5zxch51ij34rqqdpark-brlcad-7.38.0/lib:/nix/store/4znq11s8j9d29kj2l4qivl5pyhbbzy8q-zlib-1.3/lib:/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/lib:/nix/store/np3cndfk53miqg2cilv7vfdxckga665h-gcc-13.2.0-lib/lib
----------------------------------------------------
```

not sure from where that comes
