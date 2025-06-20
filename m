From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 10:25:17 +0000
Message-ID: <417811.rc2158609849@nixpkgs.nixlore.dev>
In-Reply-To: <417811.patch.3cf4c4b9dd48@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev> <417811.patch.3cf4c4b9dd48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#discussion_r2158609849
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

This test file is still present in the chroma's current `main` branch: https://github.com/chroma-core/chroma/blob/main/chromadb/test/test_chroma.py

Does that mean the concurrency issue also present on the base package?

Should I copy this to [pkgs/development/python-modules/chromadb/default.nix](https://github.com/NixOS/nixpkgs/blob/9541941f0405c4d1145923a436b205458d0b4d2a/pkgs/development/python-modules/chromadb/default.nix) ?
