From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Wed, 10 Dec 2025 10:59:01 +0000
Message-ID: <267296.rc2606191839@nixpkgs.nixlore.dev>
In-Reply-To: <267296.rc2463234808@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev> <267296.rc2463234808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#discussion_r2606191839
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
> @@ -296,13 +296,59 @@ let
> [...]
> +        expected = true;
> +      };
> +      overrideAttrs-overridePythonAttrs-test-commutation = {
> +        expr =
> +          (applyOverridePythonAttrs (overrideAttrsFooBar python-package-stub))
> +          == (overrideAttrsFooBar (applyOverridePythonAttrs python-package-stub));
>          expected = true;
>        };

Thank you! Applied.
