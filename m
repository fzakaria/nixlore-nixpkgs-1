From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Sun, 22 Jun 2025 20:56:24 +0000
Message-ID: <299542.rc2160488448@nixpkgs.nixlore.dev>
In-Reply-To: <299542@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#discussion_r2160488448
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
> @@ -116,21 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -              lib.warn
> -                "To run the NixOS tests on a non-Linux host, use the `nixosTests` attribute in your native package set instead. Ignoring package overrides if any."
> -                pkgs."cassandra_${generation}"
> -          );
> -        }
> -      ];
> -    };
> +    tests = nixosTests."cassandra_${generation}".setPackage finalAttrs.finalPackage;

`setPackage` is odd to me. I would expect it to be called `overridePackage`, that's what it does, right? Aka, without `setPackage` I still get *a* test with the default package?

Although the whole thing... looks a lot like there is a test function which needs a `package` argument, which has a default value. On the nixpkgs-side, that's just `.override { package = finalAttrs.finalPackage; }`. I see similarity to what `.callPackage` does, here. But `callPackage` does it for many packages, more generalized.

Can this be generalized, too?
