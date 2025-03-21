From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/build-nixos-manual: run on aarch64-linux too and upload the result
Date: Fri, 21 Mar 2025 19:40:07 +0000
Message-ID: <391928.rc2008222881@nixpkgs.nixlore.dev>
In-Reply-To: <391928.patch.0c2d6b0b38a9@nixpkgs.nixlore.dev>
References: <391928@nixpkgs.nixlore.dev> <391928.patch.0c2d6b0b38a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391928#discussion_r2008222881
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixos-v2.yml b/.github/workflows/manual-nixos-v2.yml
> @@ -19,7 +19,15 @@ permissions: {}
> [...]
> +      fail-fast: false
> +      matrix:
> +        system:
> +          - x86_64-linux
> +          - aarch64-linux
> +    runs-on: >-
> +      ${{ (matrix.system == 'x86_64-linux' && 'ubuntu-24.04')
> +      || (matrix.system == 'aarch64-linux' && 'ubuntu-24.04-arm') }}

Do we need to actually run this on aarch64? It should be enough to just build `-A manual.aarch64-linux` - but that should also work on an x86_64 machine, right?

If so, we could just put both of the attributes in the same job. This should be faster overall and use fewer resources, because it doesn't need to spin up another job. (yes, the job itself will run slightly longer, but I have never waited for the nixos-manual job ever - eval takes way longer anyway)
