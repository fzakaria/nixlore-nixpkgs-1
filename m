From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: enable freedreno virtio kernel mode driver
Date: Sun, 01 Dec 2024 13:46:52 +0000
Message-ID: <360572.rc1864899341@nixpkgs.nixlore.dev>
In-Reply-To: <360572.rc1864896714@nixpkgs.nixlore.dev>
References: <360572@nixpkgs.nixlore.dev> <360572.rc1864896714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360572#discussion_r1864899341
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -92,6 +92,11 @@
>      "overlay"
>      "intel-nullhw"
>    ]
> +
> +# This is ignored when freedreno is not being built. (e.g. on x86_64)
> +# virtio is needed for a guest to use DRM native context.
> +, freedrenoKernelModeDrivers ? ["msm" "virtio"]

The full list of available options is `'msm', 'kgsl', 'virtio', 'wsl'`, though not sure if `kgsl` or `wsl` are actually implemented or useful. Did not want to make it difficult for someone adventurous to enable those if they want to experiment.

But we could just hardcode `(lib.mesonOption "freedreno-kmds" "msm,virtio")` if you prefer that, I don't have a problem with that.
