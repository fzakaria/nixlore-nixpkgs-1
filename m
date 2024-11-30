From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] decasify: init at 0.8.0
Date: Sat, 30 Nov 2024 18:16:48 +0000
Message-ID: <355894.rc1864423784@nixpkgs.nixlore.dev>
In-Reply-To: <355894.rc1864031737@nixpkgs.nixlore.dev>
References: <355894@nixpkgs.nixlore.dev> <355894.rc1864031737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355894#discussion_r1864423784
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decasify/package.nix b/pkgs/by-name/de/decasify/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/alerque/decasify/releases/download/v${finalAttrs.version}/decasify-${finalAttrs.version}.tar.zst";
> +    sha256 = "sha256-HTUAb/yL3H4B/n/Ecd/fDpnTYiqwco/E07sa6pFIIU4=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) src;

@alerque adding `pname` and `version` there has the small benefit of a small benefit of producing a slightly more informative `$out` path:

```
/nix/store/x2l73974ganpvd79sdwfl0b5z1gjvlkk-decasify-0.8.0-vendor.tar.gz
```

Instead of:

```
/nix/store/c5lj5pl5ladzb9yw6mg6gkabh8xzyh6r-cargo-deps-vendor.tar.gz
```

The unfortunate detail that made this change "fail" for you, is the fact that this causes a change of hash, see:

- https://github.com/NixOS/nixpkgs/issues/85703

This worked for me locally:

```nix
  cargoDeps = rustPlatform.fetchCargoTarball {
    inherit (finalAttrs) pname version src;
    nativeBuildInputs = [ zstd ];
    dontConfigure = true;
    hash = "sha256-bD8MYufI87j//7dIAnCzmp4yoOaT81Zv1i7rjWpjPlc=";
  };
```
