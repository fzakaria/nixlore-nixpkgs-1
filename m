From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Thu, 23 Oct 2025 21:34:47 +0000
Message-ID: <267296.rc2457481241@nixpkgs.nixlore.dev>
In-Reply-To: <267296.rc2452301944@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev> <267296.rc2452301944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#discussion_r2457481241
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

Need to update the commit message:

> Test with pip, which is less likely to fail.
