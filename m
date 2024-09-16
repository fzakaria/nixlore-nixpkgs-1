From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/{assertions,warnings}: implement as tree-like attrs
Date: Mon, 16 Sep 2024 18:53:41 +0000
Message-ID: <342372.rc1761692103@nixpkgs.nixlore.dev>
In-Reply-To: <342372.patch.2f1bfe7b6e9e@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev> <342372.patch.2f1bfe7b6e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372#discussion_r1761692103
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
> @@ -1,34 +1,155 @@
> [...]
> +        };
> +
> +        # Backwards compatibility for assertions that are still written as attrs inside a list.
> +        # The attribute name will be set to the sha256 sum of the assertion message, e.g. `assertions.legacy."<sha256>" = { ... }`
> +        coercedAssertionAttrs = let
> +          coerce = xs: {
> +            legacy = lib.listToAttrs (map (assertion: lib.nameValuePair (builtins.hashString "sha256" assertion.message) assertion) xs);
> +          };

This might be more easily described by https://github.com/NixOS/nixpkgs/pull/270127
