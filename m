From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Thu, 18 Apr 2024 15:53:38 +0000
Message-ID: <301416.rc1571013688@nixpkgs.nixlore.dev>
In-Reply-To: <301416.rc1570447166@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.rc1570447166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1571013688
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook.sh b/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook.sh
> @@ -1,14 +1,25 @@
> [...]
> +    # Always create the file, even if it's empty, since setup-cuda-hook relies on its existence.
> +    # However, only populate it if strictDeps is not set.
> +    touch "$markerPath"
> +
> +    # Return early if strictDeps is set.
> +    [[ -n "${strictDeps-}" ]] && return 0
> +
> +    # Populate the file with the package name and output hash.

That's what it was doing on master: https://github.com/NixOS/nixpkgs/blob/bc279bbacf1f11a48e1f9cdf32228f27e28f0291/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root-hook.sh#L8-L12

I agree with your suggestions for things we can/should do with the setup hook -- would you add a comment on #302694?

I think other changes are best left for that PR.
