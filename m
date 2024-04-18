From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Thu, 18 Apr 2024 10:27:43 +0000
Message-ID: <301416.rc1570447166@nixpkgs.nixlore.dev>
In-Reply-To: <301416.patch.9230c2cc8d9b@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.patch.9230c2cc8d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1570447166
X-GitHub-Login: SomeoneSerge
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

Output hash? Why? I was actually thinking maybe we should make these files empty, IIRC we're not using these names in the end. The original motivation was to recognize `cuda_cudart` and handle it specially. Another use could be to recognize `cudatoolkit-legacy-runfile` and throw an error when it's used with normal packages. Atm we're not doing any of this
