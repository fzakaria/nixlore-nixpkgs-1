From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: unbreak many packages
Date: Sat, 15 Feb 2025 14:11:36 +0000
Message-ID: <382295.rc1957125097@nixpkgs.nixlore.dev>
In-Reply-To: <382295.rc1957105394@nixpkgs.nixlore.dev>
References: <382295@nixpkgs.nixlore.dev> <382295.rc1957105394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382295#discussion_r1957125097
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/unbreak.nu b/maintainers/scripts/haskell/unbreak.nu
> @@ -0,0 +1,34 @@
> [...]
> +}
> +
> +def main [] {
> +    # Technically the par-each + sed -i could cause a race condition accessing that file, but it's unlikely that we get
> +    # so many matches / packages to unbreak. Writing the file immediately has the benefit that we don't lose progress when
> +    # killing the script.
> +    $broken_config | open | get broken-packages
> +      | par-each {|package| if not (is-broken $package) { ^sed -i -e $"/^  - ($package) /d" $broken_config }}

> Is the setting applied globally or just for the builds kicked of by that instance of nix-build?

Pretty sure those affect each instance of nix-build separately.

I assume if you end up above the number of build users for `n(nix-build) x j`, then you are still limited - but it wouldn't be predictable which package is built, and which is waiting. For this script, I'd rather have a single package take very long to build, because it needs to build all dependencies with `-j1`, than having some other calls of `nix-build` waiting for available build-users.

As for `--cores`, my understanding is that **iff** the derivation's builder can use multiple cores in parallel, then you might end up with many more used threads/processes than CPU cores available.
