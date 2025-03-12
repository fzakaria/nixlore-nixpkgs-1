From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Wed, 12 Mar 2025 14:28:27 +0000
Message-ID: <386513.rc1991627604@nixpkgs.nixlore.dev>
In-Reply-To: <386513.rc1991352139@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.rc1991352139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1991627604
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -439,13 +443,29 @@ let
> [...]
>          "unittestFlagsArray"
>        ] attrs
> +      //
> +        lib.mapAttrs
> +          (
> +            name: value:
> +            lib.throwIf (finalAttrs.doInstallCheck && attrs.${name} == [ ])
> +              "${lib.getName finalAttrs}: ${name} must be unspecified, null or a non-empty list when doInstallCheck is true."

Addressed.
