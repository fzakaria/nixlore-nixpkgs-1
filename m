From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm.fetchDeps: error if lockfile version has a mismatch
Date: Tue, 25 Jun 2024 13:25:18 +0000
Message-ID: <317739.rc1652821846@nixpkgs.nixlore.dev>
In-Reply-To: <317739.rc1644541028@nixpkgs.nixlore.dev>
References: <317739@nixpkgs.nixlore.dev> <317739.rc1644541028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317739#discussion_r1652821846
X-GitHub-Login: SuperSandro2000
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

That won't do anything, as pnpm will fail with a rather cryptic error message anyway.
