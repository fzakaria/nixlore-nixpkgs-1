From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Wed, 06 Mar 2024 14:45:42 +0000
Message-ID: <288644.rc1514608308@nixpkgs.nixlore.dev>
In-Reply-To: <288644.rc1512944699@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.rc1512944699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1514608308
X-GitHub-Login: errnoh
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

@SomeoneSerge opinions about the above? Is it risky cache-wise to use all zeroes or would it be ok idea to use non-SHA custom version string?
