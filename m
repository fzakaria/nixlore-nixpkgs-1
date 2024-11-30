From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] decasify: init at 0.8.0
Date: Sat, 30 Nov 2024 18:22:36 +0000
Message-ID: <355894.rc1864425203@nixpkgs.nixlore.dev>
In-Reply-To: <355894.rc1864031819@nixpkgs.nixlore.dev>
References: <355894@nixpkgs.nixlore.dev> <355894.rc1864031819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355894#discussion_r1864425203
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decasify/package.nix b/pkgs/by-name/de/decasify/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    url = "https://github.com/alerque/decasify/releases/download/v${finalAttrs.version}/decasify-${finalAttrs.version}.tar.zst";
> +    sha256 = "sha256-HTUAb/yL3H4B/n/Ecd/fDpnTYiqwco/E07sa6pFIIU4=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) src;
> +    nativeBuildInputs = [ zstd ];
> +    dontConfigure = true;

> but perhaps @doronbehar could better explain why this is the way it is

Yes this is slightly tricky. It seems that by default the derivation that the derivation `fetchCargoTarball` builds (defined [here](https://github.com/NixOS/nixpkgs/blob/e405f30513169feedb64b5c25e7b00242010af58/pkgs/build-support/rust/fetch-cargo-tarball/default.nix#L72-L157)), tries to run the default `./configure` phase that the Nix `stdenv` tries to run. Usually for most Rust projects, there is no `./configure` script and no body has to specify that, but here and both in `sile` and `git-warp-time`, the `src` contains a `./configure` script that shouldn't be run if we just want to prefetch the rust crates...

I wouldn't consider this a bug, but perhaps the default behavior should be changed. And I agree that it would be nice to explain this in a comment, even a short one:

```
# so the cargo fetcher won't try to run the `./configure` script
```
