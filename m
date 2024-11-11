From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Mon, 11 Nov 2024 18:58:03 +0000
Message-ID: <355010.rc1837081724@nixpkgs.nixlore.dev>
In-Reply-To: <355010.rc1836055296@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.rc1836055296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1837081724
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -344,25 +344,33 @@ let
> [...]
> -      postgresql = postgresql.withJIT;
> -    } f;
> -    passthru.withoutJIT = postgresqlWithPackages {
> -      inherit buildEnv;
> -      postgresql = postgresql.withoutJIT;
> -    } f;
> +    passthru = {
> +      inherit extraPackages;

That was probably a mix of extraPlugins and withPackages.

I don't believe `pkgs` is very descriptive at all. How about we normalize the module and the passthru attribute to `extensions`?
