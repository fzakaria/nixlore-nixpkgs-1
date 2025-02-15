From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: unbreak many packages
Date: Sat, 15 Feb 2025 14:01:15 +0000
Message-ID: <382295.rc1957123365@nixpkgs.nixlore.dev>
In-Reply-To: <382295.rc1957105394@nixpkgs.nixlore.dev>
References: <382295@nixpkgs.nixlore.dev> <382295.rc1957105394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382295#discussion_r1957123365
X-GitHub-Login: sternenseemann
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

Huh, I never thought about how `-j` and `--cores` behave if you start multiple instances of `nix-build` and use the Nix daemon. Is the setting applied globally or just for the builds kicked of by that instance of `nix-build`?
