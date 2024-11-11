From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Mon, 11 Nov 2024 20:33:07 +0000
Message-ID: <355010.rc1837161691@nixpkgs.nixlore.dev>
In-Reply-To: <355010.rc1836054386@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.rc1836054386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1837161691
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/postgresql.nix b/nixos/tests/postgresql/postgresql.nix
> @@ -42,6 +51,7 @@ let
>            services.postgresql = {
>              inherit (package) ;
>              enable = true;
> +            extraPlugins = ps: with ps; [ plv8 ];

So since `plv8` seems to be broken with `jitSupport` that means that the default `postgresql` test, which you changed here, would fail for half the pg versions it tests against - all the jit variants, right?

I don't think adding the extension in here will fly.

I fully agree with your reluctance to add more VM tests.. but I don't see an alternative here.

Hopefully we can move some of the VM tests for the other extensions to non-VM tests directly on the derivation. I already did that for two tests in #352966. But we sure need to get the number of VM tests down.
