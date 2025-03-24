From: "PhoqueEberlue" <PhoqueEberlue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpu: init at 1.4.7
Date: Mon, 24 Mar 2025 16:12:17 +0000
Message-ID: <384975.rc2010497588@nixpkgs.nixlore.dev>
In-Reply-To: <384975.rc1991464604@nixpkgs.nixlore.dev>
References: <384975@nixpkgs.nixlore.dev> <384975.rc1991464604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384975#discussion_r2010497588
X-GitHub-Login: PhoqueEberlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpu/package.nix b/pkgs/by-name/st/starpu/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  # Patch shebangs for those two build time scripts
> +  postConfigure = ''
> +    patchShebangs --build doc/extractHeadline.sh doc/fixLinks.sh
> +  '';
> +
> +  enableParallelBuilding = true;
> +  # doCheck = true;

Right, I forgot to turn them on again.
It made me notice that some tests were not passing, however I think it comes from the source cause it's not working on ubuntu either, I will see with the maintainers of the software.
Meanwhile I guess it is better to keep this pull request as a draft?
Thanks for the feedback!
