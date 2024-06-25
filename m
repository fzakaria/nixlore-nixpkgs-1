From: "zxexz" <zxexz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update CUDA
Date: Tue, 25 Jun 2024 15:00:42 +0000
Message-ID: <322075.rc1652999760@nixpkgs.nixlore.dev>
In-Reply-To: <322075.rc1651366178@nixpkgs.nixlore.dev>
References: <322075@nixpkgs.nixlore.dev> <322075.rc1651366178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322075#discussion_r1652999760
X-GitHub-Login: zxexz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -187,26 +201,52 @@ filterAndCreateOverrides {
> [...]
> +              cat bin/nvcc.profile
> +              substituteInPlace bin/nvcc.profile \
> +                --replace-fail \
> +                  '$(TOP)/$(_TARGET_DIR_)/include' \
> +                  "''${!outputDev}/include" \
> +                --replace-fail \
> +                  '$(TOP)/' \
> +                  "''${!outputBin}/"

Thank for the feedback! I'll update and cleanup hopefully later today when i have a moment.
