From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Wed, 22 Oct 2025 19:28:35 +0000
Message-ID: <271762.rc2453144612@nixpkgs.nixlore.dev>
In-Reply-To: <271762.rc2452194653@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.rc2452194653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r2453144612
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -38,7 +38,10 @@ let
>          }
>        else
>          result
> -    );
> +    )
> +    // lib.optionalAttrs (f ? override) {
> +      override = lib.mirrorFunctionArgs f.override (fdrv: makeOverridablePythonPackage (f.override fdrv));
> +    };

Addressed and rebased.
