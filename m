From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] contracts: init
Date: Sun, 26 Apr 2026 12:56:56 +0000
Message-ID: <506343.rc3143506893@nixpkgs.nixlore.dev>
In-Reply-To: <506343.rc3140194675@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev> <506343.rc3140194675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343#discussion_r3143506893
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260426125656.yyFt02xOyRhb4A5aXfOPQdQ_WRIB2Y4SldLk9vJOyAo@z>

> diff --git a/nixos/tests/contracts/chaining.nix b/nixos/tests/contracts/chaining.nix
> @@ -0,0 +1,141 @@
> [...]
> +            group = "root";
> +          };
> +        };
> +
> +        # Set up credential content for the hardcoded-secret provider.
> +        testing.hardcoded-secret.fileSecrets.pgProvider.credential.content = "s3cret-db-password";
> +
> +        # Default providers.

contract requests may be fulfilled by any provider matching the contract.
the defaults make for an easy way to say you want any requests for a given contract handled by a given type of provider, so as to prevent having to wire each one manually - tho such overrides are still possible, in case you don't want them all handled the same way.
