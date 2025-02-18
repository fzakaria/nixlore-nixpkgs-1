From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Tue, 18 Feb 2025 02:39:24 +0000
Message-ID: <378705.rc1958982424@nixpkgs.nixlore.dev>
In-Reply-To: <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev> <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#discussion_r1958982424
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -144,43 +126,59 @@ let
> [...]
> +        # Group varies for most ACME units, and setup files are only used
> +        # under the acme user.
> +        UMask = "0077";
> +      };
> +    }
> 
> +    # In order to avoid race conditions creating the CA for selfsigned certs,
> +    # we have a separate service which will create the necessary files.

```suggestion
    # Avoid race conditions creating the CA for selfsigned certs
```
