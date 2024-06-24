From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update CUDA
Date: Mon, 24 Jun 2024 17:12:40 +0000
Message-ID: <322075.rc1651366178@nixpkgs.nixlore.dev>
In-Reply-To: <322075.patch.d88933934c1a@nixpkgs.nixlore.dev>
References: <322075@nixpkgs.nixlore.dev> <322075.patch.d88933934c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322075#discussion_r1651366178
X-GitHub-Login: samuela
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

iiuc the only difference between these two scripts is the `substituteInPlace` call? in that case could we simplify a bit and just split on that bit?
