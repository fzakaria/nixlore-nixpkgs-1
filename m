From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: enable freedreno virtio kernel mode driver
Date: Tue, 03 Dec 2024 12:59:29 +0000
Message-ID: <360572.rc1867682424@nixpkgs.nixlore.dev>
In-Reply-To: <360572.rc1864896714@nixpkgs.nixlore.dev>
References: <360572@nixpkgs.nixlore.dev> <360572.rc1864896714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360572#discussion_r1867682424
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

No idea, tried to ask in #freedreno on IRC but did not get a response to this particular question. I personally would be surprised though if they broke this any time soon, it was at least confirmed to me that all 4 options have some use-case (though I was told that WSL requires some extra tooling to work beside just enabling this), so even if they ever remove one of them I expect it to come with an ample deprecation warning.
