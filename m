From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Package.duckduckgo-search: fix build failure
Date: Wed, 12 Jun 2024 14:01:35 +0000
Message-ID: <310576.rc1636523907@nixpkgs.nixlore.dev>
In-Reply-To: <310576.patch.28440a293f47@nixpkgs.nixlore.dev>
References: <310576@nixpkgs.nixlore.dev> <310576.patch.28440a293f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310576#discussion_r1636523907
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
> @@ -1,57 +1,85 @@
> [...]
> +      cargoDeps = rustPlatform.fetchCargoTarball {
> +        inherit (final) src;
> +        name = "${old.pname}-${final.version}";
> +        hash = "sha256-ilGq+/gPSuNwURUWy2ZxInzmUv+PxYMxd8esxrMpr2o=";
> +      };
> +    }
> +  );
> +in

Could you please not add the overridden python package to `dependencies`?
It causes package conflicts when installed in the same environment as other packages.
For example, https://github.com/NixOS/nixpkgs/pull/319304
> Only unversioned attributes (e.g. pydantic, but not pypdantic_1) can be included in dependencies, since due to PYTHONPATH limitations we can only ever support a single version for libraries without running into duplicate module name conflicts.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
