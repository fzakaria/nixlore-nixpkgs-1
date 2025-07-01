From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sqlite-vec: init at 0.1.6
Date: Tue, 01 Jul 2025 16:58:14 +0000
Message-ID: <420393.rc2178098718@nixpkgs.nixlore.dev>
In-Reply-To: <420393.rc2178069130@nixpkgs.nixlore.dev>
References: <420393@nixpkgs.nixlore.dev> <420393.rc2178069130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420393#discussion_r2178098718
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlite-vec/default.nix b/pkgs/development/python-modules/sqlite-vec/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    aarch64-darwin = "sha256-/co19+4yQ2aKBVJV1N7k3qfu1aBtqMrUCfifrPRZU2E=";
> +    aarch64-linux = "sha256-ewUZ2c2WFkzS4I6O7SJRl/nNLwvoLLBFZ2kqCkvgLaM=";
> +    x86_64-darwin = "sha256-d0kbyqbUlvKstcwND/C4lkQ08UFSPBIeMT+afYCI3uM=";
> +    x86_64-linux = "sha256-gjsEk63YDX/oKrD+Jd98BwP0dSlBruHHsrAs7JZWyyQ=";
> +  };
> +  hash = hashes.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform}");
> +in
> +# Github repo exists, but lacks the files needed to build from source.

That bundles `sqlite-vec.[ch]` with the sqlite sources, see https://github.com/asg017/sqlite-vec/blob/main/site/compiling.md#from-the-amalgamation-build

Otherwise, it just uses `twine` to upload to PyPi without an explicit build beforehand: https://github.com/asg017/sqlite-vec/blob/a2dd24f27ec7e4a5743e58f5ab6835deea5db58d/.github/workflows/release.yaml#L295-L302
