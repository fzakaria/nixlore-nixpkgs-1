From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos-generate-config: add --flake option
Date: Wed, 12 Feb 2025 14:49:33 +0000
Message-ID: <379750.rc1952805053@nixpkgs.nixlore.dev>
In-Reply-To: <379750@nixpkgs.nixlore.dev>
References: <379750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379750#discussion_r1952805053
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -661,6 +665,15 @@ sub generateXserverConfig {
> [...]
> +    if ($flake) {
> +        my $fn = "$outDir/flake.nix";
> +        print STDERR "writing $fn...\n";
> +        mkpath($outDir, 0, 0755);
> +        write_file($fn, <<EOF);
> +        @flake@
> +EOF
> +    }

I didn't look at the perl code until now, but I think we shouldn't overwrite the `flake.nix` by default. Let's structure this the same way we do with `configuration.nix` below.
```suggestion
    $fn = "$outDir/flake.nix";
    if ($flake && ($force || ! -e $fn)) {
        print STDERR "writing $fn...\n";
        mkpath($outDir, 0, 0755);
        write_file($fn, <<EOF);
        @flake@
EOF
    }
```
