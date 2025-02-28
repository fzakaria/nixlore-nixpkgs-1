From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Fri, 28 Feb 2025 11:04:29 +0000
Message-ID: <375328.rc1975227430@nixpkgs.nixlore.dev>
In-Reply-To: <375328.patch.75507ec6f8c4@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.patch.75507ec6f8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1975227430
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  fetchFromGitea,
> +  makeWrapper,
> +  writeShellApplication,
> +  python3Packages,
> +  lib,
> +}:
> +
> +stdenv.mkDerivation rec {

You should use `finalAttrs` here instead of `rec` as that's better for overriding things (see [comparison](https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370)):

```suggestion
stdenv.mkDerivation (finalAttrs: {
```

Then, in places where attributes are re-used, you'd need to prefix them with `finalAttrs`, for example:

```nix
a = finalAttrs.version;
```

The derivation doesn't appear to be using any internal attributes anyways so you can just remove `rec`, but this is something good to know in general.
