From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] decasify: init at 0.8.0
Date: Sat, 30 Nov 2024 07:05:39 +0000
Message-ID: <355894.rc1864138388@nixpkgs.nixlore.dev>
In-Reply-To: <355894.rc1864031819@nixpkgs.nixlore.dev>
References: <355894@nixpkgs.nixlore.dev> <355894.rc1864031819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355894#discussion_r1864138388
X-GitHub-Login: alerque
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

A comment might be appropriate, but perhaps @doronbehar could better explain why this is the way it is and suggest accurate comment wording. This is a solution we worked out for the `git-warp-time` derivation and also applied to `sile`. I just know it doesn't work right without it. It seems to be a bug in the Nix build system actually because ZIP or GZIP compressed sources are handled differently. The extraction from `fetchurl` happens more or less automatically with the right decompression either way, but `rustPlatform.fetchCargoTarball` doesn't catch a clue and follow suite. If you happen to have downloaded and cached the upstream sources already (e.g. fetched locally to figure out the hash) then a local build will work fine without this bit, but it will fail remotely in CI where the matching hash artifact doesn't exist *before* the build.
