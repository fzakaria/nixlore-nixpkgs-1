From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: unbreak many packages
Date: Sat, 15 Feb 2025 13:20:08 +0000
Message-ID: <382295.rc1957116766@nixpkgs.nixlore.dev>
In-Reply-To: <382295.rc1957105394@nixpkgs.nixlore.dev>
References: <382295@nixpkgs.nixlore.dev> <382295.rc1957105394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382295#discussion_r1957116766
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

IIUC, it uses the number of cores on my machine, at least `ps` tells me that ;)

I intentionally limited `max-jobs` and `cores` (both for nix-build) to 1 above, so that we don't end up with `<nu-shell-jobs> * <nix-build-max-jobs> * <cores>` if we end up having to build dependencies.
