From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 31 Mar 2025 04:50:14 +0000
Message-ID: <347797.rc2020408464@nixpkgs.nixlore.dev>
In-Reply-To: <347797.rc2009212208@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.rc2009212208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r2020408464
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,518 @@
> [...]
> +                    type = types.nullOr types.ints.positive;
> +                    example = 4;
> +                    default = null;
> +                    description = ''
> +                      Set number of workers to be created and automatically assigned. Workers will be pinned to
> +                      N consecutive CPU cores while skipping {option}`skip-cores` CPU core(s) and main thread's core.
> +
> +                      {option}`skip-cores` and {option}`workers` are incompatible with {option}`corelist-workers`.

I think it's fine to leave it as-is, `main-core`+`corelist-workers` and `skip-cores`+`workers` are two different ways of pinning VPP threads.
