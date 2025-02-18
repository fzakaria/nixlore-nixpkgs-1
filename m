From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: add --flake option
Date: Tue, 18 Feb 2025 07:50:14 +0000
Message-ID: <383033.rc1959224508@nixpkgs.nixlore.dev>
In-Reply-To: <383033.patch.1606ea91b440@nixpkgs.nixlore.dev>
References: <383033@nixpkgs.nixlore.dev> <383033.patch.1606ea91b440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383033#discussion_r1959224508
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -661,6 +665,15 @@ sub generateXserverConfig {
> [...]
> +    $fn = "$outDir/flake.nix";
> +    if ($flake && ($force || ! -e $fn)) {
> +        print STDERR "writing $fn...\n";
> +        mkpath($outDir, 0, 0755);
> +        write_file($fn, <<EOF);
> +        @flake@
> +EOF
> +    }

```suggestion
    if ($flake) {
        if ($force || ! -e $fn) {
            print STDERR "writing $fn...\n";
            mkpath($outDir, 0, 0755);
            write_file($fn, <<EOF);
            @flake@
EOF
        } else {
            print STDERR "warning: not overwriting existing $fn\n";
        }
    }
```
missed adding the warning earlier
