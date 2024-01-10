From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-wide: cudaPackages attributes should not cause default eval to fail
Date: Wed, 10 Jan 2024 17:05:42 +0000
Message-ID: <274319.rc1447674647@nixpkgs.nixlore.dev>
In-Reply-To: <274319.patch.9bebd9e72d6b@nixpkgs.nixlore.dev>
References: <274319@nixpkgs.nixlore.dev> <274319.patch.9bebd9e72d6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274319#discussion_r1447674647
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/flags.nix b/pkgs/development/cuda-modules/flags.nix
> @@ -131,39 +131,29 @@ let
> [...]
> -      "x86_64-windows"
> -    else
> -      "unsupported-${redistArch}";
> +  # NOTE: This function *will* be called by unsupported systems because `cudaPackages` is part of
> +  # `all-packages.nix`, which is evaluated on all systems. As such, we need to handle unsupported
> +  # systems gracefully.
> +  # getNixSystem :: String -> String
> +  getNixSystem = redistArch: attrsets.attrByPath [ redistArch ] "unsupported-${redistArch}" {

To be clear, I introduced the stringly string because I was in a rush. We should probably return some sort of `Result`/`{ value, error }` (e.g. in the format of `tryEval`)


I'll add a ticket to the project board for that
