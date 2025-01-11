From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiramisu: 2.0-unstable-2023-03-29 -> 2.0.20240610
Date: Sat, 11 Jan 2025 14:42:44 +0000
Message-ID: <371038.rc1912061071@nixpkgs.nixlore.dev>
In-Reply-To: <371038.patch.d36864bd0c03@nixpkgs.nixlore.dev>
References: <371038@nixpkgs.nixlore.dev> <371038.patch.d36864bd0c03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371038#discussion_r1912061071
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiramisu/package.nix b/pkgs/by-name/ti/tiramisu/package.nix
> @@ -7,16 +7,14 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation rec {
> -  pname = "tiramisu";
> -  # FIXME: once a newer release in upstream is available
> -  version = "2.0-unstable-2023-03-29";
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "tiramisu";

I'm afraid this is incorrect. According to [the docs](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#using-stdenv-sec-using-stdenv):

> Specifying a `name` and a `src` is the absolute minimum Nix requires. For convenience, you can also use `pname` and `version` attributes and `mkDerivation` will automatically set `name` to `"${pname}-${version}"` by default.

```suggestion
  pname = "tiramisu";
```

If we were to use `name`, we'd have to set it to `name = "tiramisu-2.0.20240610";`, but the preferred way is to have this separately stored as `pname` and `version`.
