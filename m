From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Wed, 22 Oct 2025 14:27:26 +0000
Message-ID: <267296.rc2452301944@nixpkgs.nixlore.dev>
In-Reply-To: <267296.patch.ca6c0900829c@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev> <267296.patch.ca6c0900829c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#discussion_r2452301944
X-GitHub-Login: MattSturgeon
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

I'd rather avoid this if possible.

This is only used for `pkgsAllowingBroken.python3Packages.pip`... Couldn't we replace that with a locally defined test-fixture, rather than using a "production" package?
