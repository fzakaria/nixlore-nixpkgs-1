From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wuffs: init at 0.4.0-alpha.9
Date: Thu, 18 Sep 2025 10:19:33 +0000
Message-ID: <424125.rc2358379660@nixpkgs.nixlore.dev>
In-Reply-To: <424125.patch.f9d48637fda0@nixpkgs.nixlore.dev>
References: <424125@nixpkgs.nixlore.dev> <424125.patch.f9d48637fda0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424125#discussion_r2358379660
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wu/wuffs/package.nix b/pkgs/by-name/wu/wuffs/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  postInstall =
> +    let
> +      pkgconfig = replaceVars ./wuffs.pc {
> +        LIB = placeholder "lib";
> +        DEV = placeholder "dev";
> +        DESCRIPTION = finalAttrs.meta.description;
> +        VERSION = finalAttrs.version;
> +      };

This is wrong and won't work as expected.

`placeholder` will resolve to the derivation that `replaceVars` creates, not the derivation of this package.

But since this derivation doesn't have `lib` or `dev` outputs, the `.pc` file just looks like this:

```
prefix=/0sra2y18lr3h6j58qjm0w46yv36h1wjmilb09n8aimdpivdymscx
exec_prefix=${prefix}
libdir=${prefix}/lib
includedir=/02qcpld1y6xhs5gz9bchpxaw0xdhmsp5dv88lh25r2ss44kh8dxz/include/wuffs
```

i.e. the placeholders are not replaced.
