From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 27 Jan 2025 05:24:40 +0000
Message-ID: <376299.rc1929997815@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r1929997815
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +            # Remove timestamp and sort the json files
> +            #   rm -rf $out/v3/tmp
> +            #   for f in $(find $out -name "*.json"); do
> +            #     jq --sort-keys "del(.. | .checkedAt?)" $f | sponge $f
> +            #   done
> +
> +              runHook postFixup
> +          '';

```suggestion
          # Build a reproducible tarball, per instructions at https://reproducible-builds.org/docs/archives/
          fixupPhase = args.fixupPhase or ''
            runHook preFixup

            tar --sort-name \
              --mtime="@$SOURCE_DATE_EPOCH" \
              --owner=0 --group=0 --numeric-owner \
              --pax-option=exthdr.name=%d/PaxHeaders/%f,delete=atime,delete=ctime \
              -czf $out $BUN_INSTALL_CACHE_DIR

              runHook postFixup
          '';
```
This is something that should've (and still should be but hash invalidation sucks) been in the pnpm hook. We can save *massive* amounts of network traffic and storage by compressing our modules like this, similar to `fetchCargoTarball`

And not sure if what's commented above is actually needed here...? But if it is, just add it above this
