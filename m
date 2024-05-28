From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Tue, 28 May 2024 06:06:58 +0000
Message-ID: <315176.rc1616641811@nixpkgs.nixlore.dev>
In-Reply-To: <315176.patch.2c41534d7517@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev> <315176.patch.2c41534d7517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1616641811
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/locales.nix b/pkgs/os-specific/bsd/freebsd/pkgs/locales.nix
> @@ -0,0 +1,51 @@
> [...]
> +  localedef,
> +  allLocales ? true,
> +  locales ? [ "en_US.UTF-8" ],
> +}:
> +let
> +  build =
> +    name: needsLocaledef:
> +    mkDerivation {

Do we really need to use 11 derivations for this, rather than 1?
