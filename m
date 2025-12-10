From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Wed, 10 Dec 2025 11:23:27 +0000
Message-ID: <267296.rc2606265681@nixpkgs.nixlore.dev>
In-Reply-To: <267296.rc2452301944@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev> <267296.rc2452301944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#discussion_r2606265681
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
> @@ -7,6 +7,15 @@
> [...]
> +  # We are testing the overriding result of these packages without building them.
> +  pkgsAllowingBroken = pkgs.extend (
> +    finalAttrs: previousAttrs: {
> +      config = previousAttrs.config // {
> +        allowBroken = true;
> +      };
> +    }
> +  );

The test package is now a pseudo-package `python-package-stub`.
