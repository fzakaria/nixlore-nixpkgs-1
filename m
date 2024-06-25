From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update CUDA
Date: Tue, 25 Jun 2024 12:15:15 +0000
Message-ID: <322075.rc1652697886@nixpkgs.nixlore.dev>
In-Reply-To: <322075.rc1651366178@nixpkgs.nixlore.dev>
References: <322075@nixpkgs.nixlore.dev> <322075.rc1651366178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322075#discussion_r1652697886
X-GitHub-Login: SomeoneSerge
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

👍🏻 The current let-in version does make it fairly hard to compare the two branches
