From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Wed, 06 Mar 2024 21:45:22 +0000
Message-ID: <293058.rc1515196529@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1515176244@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1515176244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1515196529
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  buildInputs = [
> +    avahi
> +    boost
> +    cudaPackages.cuda_cudart
> +    eigen
> +    ffmpeg
> +    freetype
> +    git

👍🏻 I see. But to reiterate, it's the same logic as with `cuda_nvcc`: if it's executed at build time on the build machine it's `nativeBuildInputs`. If it's linked as a library or its path is recorded to be executed later in the host environment, it's `buildInputs`
