From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Thu, 04 Apr 2024 21:39:42 +0000
Message-ID: <301416.rc1552485242@nixpkgs.nixlore.dev>
In-Reply-To: <301416.rc1552484149@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.rc1552484149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1552485242
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root/mark-for-cudatoolkit-root.sh b/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root/mark-for-cudatoolkit-root.sh
> @@ -0,0 +1,78 @@
> [...]
> +# Returns 0 (success) if the hook should be run, 1 (failure) otherwise.
> +# This allows us to use short-circuit evaluation to avoid running the hook when it shouldn't be.
> +markForCUDAToolkit_ROOTGuard() {
> +    local guard="Skipping"
> +    local reason=""
> +
> +    # This hook is meant only to add a stub file to the nix-support directory of the package including it in its
> +    # nativeBuildInputs, so that the setup hook propagated by cuda_nvcc, setup-cuda, can detect it and add the

I misread, sorry
