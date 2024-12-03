From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: enable freedreno virtio kernel mode driver
Date: Tue, 03 Dec 2024 13:06:26 +0000
Message-ID: <360572.rc1867691822@nixpkgs.nixlore.dev>
In-Reply-To: <360572.rc1864896714@nixpkgs.nixlore.dev>
References: <360572@nixpkgs.nixlore.dev> <360572.rc1864896714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360572#discussion_r1867691822
X-GitHub-Login: K900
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

Next time, please just check the build files. https://gitlab.freedesktop.org/mesa/mesa/-/blob/main/meson_options.txt?ref_type=heads#L222
