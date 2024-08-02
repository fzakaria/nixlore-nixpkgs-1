From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda: add 12.4, add 12.5
Date: Fri, 02 Aug 2024 11:24:43 +0000
Message-ID: <328984.rc1701719761@nixpkgs.nixlore.dev>
In-Reply-To: <328984.patch.32fda54dd307@nixpkgs.nixlore.dev>
References: <328984@nixpkgs.nixlore.dev> <328984.patch.32fda54dd307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328984#discussion_r1701719761
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -210,7 +210,13 @@ filterAndCreateOverrides {
> [...]
>            EOF
> -        '';
> +        ''
> +        + (lib.optionalString (cudaOlder "12.5") ''
> +          substituteInPlace bin/nvcc.profile \
> +            --replace-fail \
> +              '$(TOP)/$(_NVVM_BRANCH_)' \
> +              "''${!outputBin}/nvvm" \

Can you add a comment about how nvcc discovers nvvm instead?
