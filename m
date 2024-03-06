From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Wed, 06 Mar 2024 22:08:44 +0000
Message-ID: <293058.rc1515219749@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1515176244@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1515176244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1515219749
X-GitHub-Login: Scrumplex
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

Not quite accurate. `nativeBuildInputs` and `buildInputs` is more related to cross compilation use-cases. For example, if you want to compile an aarch64 package on an x86_64 machine, you will need build-tools that are native to the build platform (hence `nativeBuildInputs`), while the build itself is going to need libraries and other dependencies of the host platform (host platform being the platform we are building for).

A lot more detail is provided in the Nixpkgs manual: https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies-reference
