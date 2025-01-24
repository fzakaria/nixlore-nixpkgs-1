From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedistar: init at 1.11.0
Date: Fri, 24 Jan 2025 19:09:44 +0000
Message-ID: <366043.rc1929125562@nixpkgs.nixlore.dev>
In-Reply-To: <366043.rc1922906348@nixpkgs.nixlore.dev>
References: <366043@nixpkgs.nixlore.dev> <366043.rc1922906348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366043#discussion_r1929125562
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedistar/package.nix b/pkgs/by-name/fe/fedistar/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    hash = "sha256-x7PljFqxC3Zht3ZEAZTA6/BClZ0g7VH2HpQLGKqQ8qo=";
> +  };
> +  frontend-build = stdenvNoCC.mkDerivation (finalAttrs: {
> +    pname = "fedistar-frontend";
> +    inherit version src;
> +    pnpmDeps = pnpm.fetchDeps {
> +      inherit pname version src;
> +      hash = "sha256-RqTAb01W8/qcQonh44bT7zeeJEuLekfZW66mfT2vYYw=";

Thanks for reporting this! I can also confirm it's not reproducible. A temp directory name is randomly generated each time:
```console
nixpkgs2 ❯ diff -r 1 2                                                                                              
Only in 1/v10/tmp: _tmp_68_aae1029d54f37bf8961de885d7ec607d
Only in 2/v10/tmp: _tmp_68_d2d4b5669f851afbf4846ee67f32ca60
nixpkgs2 ❯ diff -r 1/v10/tmp/_tmp_68_aae1029d54f37bf8961de885d7ec607d 2/v10/tmp/_tmp_68_d2d4b5669f851afbf4846ee67f32ca60
nixpkgs2 ❯ 
```
I'll open a PR to fix it soon.
