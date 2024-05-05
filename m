From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] criterion: 2.4.1 -> 2.4.2, add maintainer, migrate by-name, add version check
Date: Sun, 05 May 2024 16:20:19 +0000
Message-ID: <308951.rc1590350311@nixpkgs.nixlore.dev>
In-Reply-To: <308951.rc1590014284@nixpkgs.nixlore.dev>
References: <308951@nixpkgs.nixlore.dev> <308951.rc1590014284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308951#discussion_r1590350311
X-GitHub-Login: Sigmanificient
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

What do you mean by a full suited test?
I made a nixos test before, but i was requested to remove it
- see: https://github.com/NixOS/nixpkgs/pull/308951#discussion_r1589924732

## 

> 2. It's better to transplant this expression in a proper file, say `tests/001-version.nix`.

Other derivation doesn't seem to follow this logic:
- [packages with `passthru.tests.version`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20passthru.tests.version&type=code)
