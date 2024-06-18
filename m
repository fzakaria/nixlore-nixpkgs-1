From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm.fetchDeps: error if lockfile version has a mismatch
Date: Tue, 18 Jun 2024 12:39:04 +0000
Message-ID: <317739.rc1644396740@nixpkgs.nixlore.dev>
In-Reply-To: <317739.patch.7a1cd1fcf17e@nixpkgs.nixlore.dev>
References: <317739@nixpkgs.nixlore.dev> <317739.patch.7a1cd1fcf17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317739#discussion_r1644396740
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -36,15 +36,27 @@
> [...]
>          ];
>  
>          installPhase = ''
>            runHook preInstall
>  
> +          lockfileVersion="$(yq -r .lockfileVersion pnpm-lock.yaml)"
> +          if [[ ''${lockfileVersion:0:1} -gt ${lib.versions.major pnpm.version} ]]; then
> +            echo "ERROR: lockfileVersion in pnpm-lock.yaml is too new for the provided pnpm version ${lib.versions.major pnpm.version}!"

Come to think about it, it's probably also good to print what the lockfileVersion is for convenience
```suggestion
            echo "ERROR: lockfileVersion in pnpm-lock.yaml ($lockfileVersion) is too new for the provided pnpm version (${lib.versions.major pnpm.version})!"
```
