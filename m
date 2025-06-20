From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 16:01:56 +0000
Message-ID: <417811.rc2159304631@nixpkgs.nixlore.dev>
In-Reply-To: <417811.rc2158609849@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev> <417811.rc2158609849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#discussion_r2159304631
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
> @@ -45,7 +45,46 @@ let
> [...]
> +
> +          # Hypothesis FailedHealthCheck due to nested @given tests
> +          "chromadb/test/cache/test_cache.py"
> +
> +          # Tests fail when running in parallel.
> +          # E.g. when building the building python 3.12 and 3.13 versions simultaneously.
> +          # ValueError: An instance of Chroma already exists for ephemeral with different settings
> +          "chromadb/test/test_chroma.py"

> P.S. Technically, these last two tests could be excluded on Darwin only. 

I reproduced the issue on x86_64-linux here: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2987864344
