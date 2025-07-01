From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Tue, 01 Jul 2025 10:46:32 +0000
Message-ID: <299542.rc2177218296@nixpkgs.nixlore.dev>
In-Reply-To: <299542.rc2160488448@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev> <299542.rc2160488448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#discussion_r2177218296
X-GitHub-Login: roberth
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

The tests aren't callPackage-based anymore, to simplify two "dependency injectors" into just one, which is the module system with its module arguments.

`setPackage` "takes" that general functionality and narrows it down to a single use case in a way that supports running the tests on macOS VM hosts. And it tries to do so in a developer friendly way, with a workaround for a common error scenario and a descriptive error when the combination of features (overriding and cross-platform passthru tests) is not supported.

So the easy answer is it doesn't need to be generalized. Contributors can use module arguments or options directly.
OTOH yes, it could be generalized to support multiple packages at once.
