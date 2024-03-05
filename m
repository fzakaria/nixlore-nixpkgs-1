From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Tue, 05 Mar 2024 23:25:36 +0000
Message-ID: <288644.rc1513619280@nixpkgs.nixlore.dev>
In-Reply-To: <288644.rc1512944699@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.rc1512944699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1513619280
X-GitHub-Login: jcaesar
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

It's from https://github.com/vosen/ZLUDA/releases/tag/v3. My idea was to set it to something that upstream would recognize as "version 3 but packaged by nix" if somebody pasted some logs into a GH issue on their repo.  
I think the hash is used to invalidate cache when the installed version of zluda changes, so all zeros would be a bit bad. But what I initially suggested also isn't good, since changing it might be forgotten.

How about changing it to `v${version}-nix` or so?
