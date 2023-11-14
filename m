From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.tests.release: build nix without flaky aws-sdk-cpp
Date: Tue, 14 Nov 2023 04:12:29 +0000
Message-ID: <266443.rc1391962269@nixpkgs.nixlore.dev>
In-Reply-To: <266443@nixpkgs.nixlore.dev>
References: <266443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266443#discussion_r1391962269
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40537,6 +40537,19 @@ with pkgs;
> [...]
> +  # CI.  Bonus: the tests build way faster.
> +  nixVersions-without-aws-sdk =
> +    builtins.mapAttrs (_: pkg:
> +      if lib.isDerivation pkg
> +      then pkg.override { withAWS = false; }
> +      else pkg)
> +      nixVersions;
> +

This is a more involved change now though. This adds a new attribute to the effective interface of Nixpkgs that needs some stability guarantees. I think it would be best for now to keep the change local to lib.
