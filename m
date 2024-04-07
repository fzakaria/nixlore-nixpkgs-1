From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Sun, 07 Apr 2024 20:50:04 +0000
Message-ID: <288644.rc1555084174@nixpkgs.nixlore.dev>
In-Reply-To: <288644.rc1512944699@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.rc1512944699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1555084174
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zluda/package.nix b/pkgs/by-name/zl/zluda/package.nix
> @@ -40,16 +40,28 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> +  # vergen panics if the .git directory isn't present
> +  # Disable vergen and manually set env
> +  postPatch = ''
> +    substituteInPlace zluda/build.rs \
> +      --replace-fail 'vergen(Config::default())' 'Some(())'
> +    '';
> +  env.VERGEN_GIT_SHA = "1b9ba2b2333746c5e2b05a2bf24fa6ec3828dcdf-nix";

Sorry for dropping out of the loop. I don't think this matters a whole lot, as you said it's probably only used for logging, so at most we risk confusion. With the value manually specified in `env.VERGEN_GIT_SHA` it'll likely get out of sync with `src` at some point (we'll just forget to update it) which will create more confusion than an explicit fake all-zeros sha1. We could fetch by commit id and reuse it in `env`, this way it'd be sort of "self-verified", but that probably won't integrate with the auto-update bot too well.

...or we could put an arbitrary string (`src.rev`) in `VERGEN_GIT_SHA`

EDIT: maybe beware of the slashes
