From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numbat: Add modules folder
Date: Tue, 07 Nov 2023 11:38:44 +0000
Message-ID: <265744.rc1384785009@nixpkgs.nixlore.dev>
In-Reply-To: <265744.rc1384564936@nixpkgs.nixlore.dev>
References: <265744@nixpkgs.nixlore.dev> <265744.rc1384564936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265744#discussion_r1384785009
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numbat/package.nix b/pkgs/by-name/nu/numbat/package.nix
> @@ -24,6 +24,13 @@ rustPlatform.buildRustPackage rec {
>      darwin.apple_sdk.frameworks.Security
>    ];
>  
> +  NUMBAT_SYSTEM_MODULE_PATH = "${placeholder "out"}/share/${pname}/modules";

Even though both `ENV_VAR = "value";` and `env.ENV_VAR = "value";` set an environment variable, the latter is explicit and allows for environment variables that would otherwise conflict with the derivations attributes, *e. g.*, `env.pname = "foo";` sets the **environment variable** `pname`, while `pname = "foo";` sets the **derivation attribute** `pname`.

However, as you noticed, not all packages use the `env` attribute, but I believe It is preferred.
