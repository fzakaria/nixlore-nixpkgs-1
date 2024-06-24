From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 24 Jun 2024 09:15:26 +0000
Message-ID: <294504.rc1650655935@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1650520635@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1650520635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1650655935
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -78,25 +107,37 @@ let
> [...]
> +      + lib.optionalString stdenv'.isDarwin " -fuse-ld=lld"
> +      # Makes cross-compiling work when xml2-config can't be executed on the host.
> +      # Fixed upstream in https://github.com/postgres/postgres/commit/0bc8cebdb889368abdf224aeac8bc197fe4c9ae6
> +      + lib.optionalString (olderThan "13") " -I${libxml2.dev}/include/libxml2";
> +
> +    # This could be removed once the upstream issue is resolved:
> +    # https://postgr.es/m/flat/427c7c25-e8e1-4fc5-a1fb-01ceff185e5b%40technowledgy.de
> +    configureFlagsArray = lib.optionalString (stdenv'.isDarwin && atLeast "16") "LDFLAGS_EX_BE=-Wl,-export_dynamic";

For structured attributes, configureFlags and configureFlagsArray should be identical.

https://github.com/NixOS/nixpkgs/blob/0360d94ec3386befc146cc7e3986fa17fb9de3b8/pkgs/stdenv/generic/setup.sh#L1295-L1301
https://github.com/NixOS/nixpkgs/blob/0360d94ec3386befc146cc7e3986fa17fb9de3b8/pkgs/stdenv/generic/setup.sh#L286-L290
