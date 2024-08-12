From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Mon, 12 Aug 2024 11:24:20 +0000
Message-ID: <329721.rc1713585122@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1712951459@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1712951459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1713585122
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  # For some reason libxml2 package headers are in subdirectory and thus aren’t
> +  # picked up by stdenv’s C compiler wrapper (see ccWrapper_addCVars). This
> +  # doesn’t really belong here and either should be part of libxml2 package or
> +  # libxml2 in Nixpkgs can just fix their header paths.
> +  env.NIX_CFLAGS_COMPILE = "-isystem ${libxml2.dev}/include/libxml2";

>I guess this happens to work because most things use `pkg-config` to find the headers?

Yes, though some other packages set `NIX_CFLAGS_COMPILE` as well. E.g. https://github.com/NixOS/nixpkgs/blob/2e11a22606820ece544b1b7f14de9ae32392ef9a/pkgs/servers/sql/postgresql/generic.nix#L90-L92

Uh, yes, libxml2 also has its own `xml2-config` program that is similar to pkgconf/pkg-config and usually does not work when cross-compiling…

I’m not really sure if there is some knob in libxml2 build system to put the headers in `$dev/include` instead of `$dev/include/libxml2`, but at the very least it should be possible to just move the headers post install and add a symlink for compatibility.
```
mv $dev/include/libxml2 libxml2
rmdir $dev/include
mv libxml2 $dev/include
ln -s . $dev/include/libxml2
```
