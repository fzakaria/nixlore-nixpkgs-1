From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davis: init at 4.4.1
Date: Wed, 27 Mar 2024 07:09:58 +0000
Message-ID: <298938.rc1540576947@nixpkgs.nixlore.dev>
In-Reply-To: <298938.rc1539970302@nixpkgs.nixlore.dev>
References: <298938@nixpkgs.nixlore.dev> <298938.rc1539970302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298938#discussion_r1540576947
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davis/package.nix b/pkgs/by-name/da/davis/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  patches = [
> +    # Symfony loads .env files from the same directory as composer.json
> +    # The .env files contain runtime configuration that shouldn't be baked into deriviation for the package
> +    # This patch adds a few extension points exposing three environment variables:
> +    #    RUNTIME_DIRECTORY (where to load .env from), CACHE_DIRECTORY and LOG_DIRECTORY (symfony cache and log rw directories)
> +    ./davis-data.patch

I wrote the patch, so the source is me. There's no where to fetch it from.  I added the comment to explain why I created it.
