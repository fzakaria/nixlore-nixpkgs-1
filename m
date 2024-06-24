From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmctl: init at v0.99-unstable-2024-05-14
Date: Mon, 24 Jun 2024 08:57:22 +0000
Message-ID: <321521.rc1650625778@nixpkgs.nixlore.dev>
In-Reply-To: <321521.rc1650488073@nixpkgs.nixlore.dev>
References: <321521@nixpkgs.nixlore.dev> <321521.rc1650488073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321521#discussion_r1650625778
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmctl/package.nix b/pkgs/by-name/vm/vmctl/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp vmctl $out/bin
> +    cp -r cmd $out/bin
> +    cp -r common $out/bin
> +    cp -r contrib $out/bin
> +    cp -r lib $out/bin

Ah, sorry. I didn't intend for you to replace the entirety of BASEDIR with `..`, it was more like "if BASEDIR always points to `$out/bin` and does so in a dynamic way, then maybe we can override `BASEDIR` to be `$BASEDIR/..` somehow".

As for the dollar symbol thing, nix uses `${}` to interpolate it's own variables. You can write `''${}` to escape the nix interpolation and leave it for bash.

Seeing as how `BASEDIR` is only set once, maybe something like this would work?

```
postPatch = ''
  substituteInPlace vmctl \
    --replace 'BASEDIR="$(dirname "$(readlink -f "''${BASH_SOURCE[0]}")")"' 'BASEDIR="${placeholder "out"}"'
'';
```
