From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] criterion: 2.4.1 -> 2.4.2, add maintainer, migrate by-name, add version check
Date: Sun, 05 May 2024 16:37:23 +0000
Message-ID: <308951.rc1590353433@nixpkgs.nixlore.dev>
In-Reply-To: <308951.rc1590014284@nixpkgs.nixlore.dev>
References: <308951@nixpkgs.nixlore.dev> <308951.rc1590014284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308951#discussion_r1590353433
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/criterion/package.nix b/pkgs/by-name/cr/criterion/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +  outputs = [
> +    "dev"
> +    "out"
> +  ];
> +
> +  passthru.tests = {
> +    version =

> 1. A full custom test is better suited here.

@AndersonTorres Please clarify what you mean by a "full custom test". Do you mean writing a lambda function to generate test derivations?

> > 2. It's better to transplant this expression in a proper file, say `tests/001-version.nix`
>
> Other derivation doesn't seem to follow this logic:
>
> * [packages with passthru.tests.version](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20passthru.tests.version&type=code)

@Sigmanificient I don't think it invalidates the point, better late than never to apply a good practice.
