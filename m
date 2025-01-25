From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] echidna 2.2.6 + fix hevm on ghc98
Date: Sat, 25 Jan 2025 13:12:26 +0000
Message-ID: <376526.rc1929540606@nixpkgs.nixlore.dev>
In-Reply-To: <376526.rc1929536946@nixpkgs.nixlore.dev>
References: <376526@nixpkgs.nixlore.dev> <376526.rc1929536946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376526#discussion_r1929540606
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/echidna/package.nix b/pkgs/by-name/ec/echidna/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
> +      remove-references-to -t ${warp.out} "$out/bin/echidna"
> +      remove-references-to -t ${wreq.out} "$out/bin/echidna"
> +    ''
> +    # make slither-analyzer a runtime dependency
> +    + ''
> +      wrapProgram $out/bin/echidna \
> +        --set PATH ${

```
$ cat result/bin/echidna 
#! /nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash -e
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/8p8wm7y1p2sw0005bawddack82x01krb-python3.12-slither-analyzer-0.10.3/bin'':'/':'}
PATH='/nix/store/8p8wm7y1p2sw0005bawddack82x01krb-python3.12-slither-analyzer-0.10.3/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
exec -a "$0" "/nix/store/b0h9mhpvm1sjvgzk0bisx8i95nfs4j11-echidna-2.2.6/bin/.echidna-wrapped"  "$@" 
```

Done.
