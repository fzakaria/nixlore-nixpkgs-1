From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Sun, 16 Feb 2025 21:47:12 +0000
Message-ID: <378705.rc1957421852@nixpkgs.nixlore.dev>
In-Reply-To: <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev> <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#discussion_r1957421852
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/acme/server/default.nix b/nixos/tests/common/acme/server/default.nix
> @@ -100,28 +60,46 @@ in
> [...]
> +              (builtins.replaceStrings ["*."] [""])
> +              ([domain] ++ cfg.extraDomainNames)
> +            )
> +            cfg.configuration.security.acme.certs
> +          )
> +          # A specialisation's config is nested under its configuration attribute.
> +          # For ease of use, nest the root node's configuration simiarly.
> +          ([{ configuration = node; }] ++ (builtins.attrValues node.specialisation))

```suggestion
          ([ { configuration = node; } ] ++ (builtins.attrValues node.specialisation))
```
