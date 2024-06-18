From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm.fetchDeps: error if lockfile version has a mismatch
Date: Tue, 18 Jun 2024 14:12:00 +0000
Message-ID: <317739.rc1644541028@nixpkgs.nixlore.dev>
In-Reply-To: <317739.patch.7a1cd1fcf17e@nixpkgs.nixlore.dev>
References: <317739@nixpkgs.nixlore.dev> <317739.patch.7a1cd1fcf17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317739#discussion_r1644541028
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -38,11 +40,18 @@
> [...]
>          ];
>  
>          installPhase = ''
>            runHook preInstall
>  
> +          lockfileVersion="$(yq -r .lockfileVersion pnpm-lock.yaml)"
> +          if [[ ''${lockfileVersion:0:1} -gt ${lib.versions.major pnpm.version} ]]; then
> +            echo "ERROR: lockfileVersion in pnpm-lock.yaml is to new for the provided pnpm version ${lib.versions.major pnpm.version}!"

I started with some corrections and improvements, and continued with a suggested way to overcome this check.

```suggestion
            echo "ERROR: lockfileVersion $lockfileVersion in pnpm-lock.yaml is" \
              "too new for the provided pnpm version" \
              "${lib.versions.major pnpm.version}! Set" \
              "pnpmDontCheckLockfileVersion=true to avoid this error if you're" \
              "sure it won't cause other issues" >&2
```
