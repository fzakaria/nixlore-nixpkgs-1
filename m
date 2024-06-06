From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm.fetchDeps: error if lockfile version has a mismatch
Date: Thu, 06 Jun 2024 13:11:31 +0000
Message-ID: <317739.rc1629510487@nixpkgs.nixlore.dev>
In-Reply-To: <317739.patch.7a1cd1fcf17e@nixpkgs.nixlore.dev>
References: <317739@nixpkgs.nixlore.dev> <317739.patch.7a1cd1fcf17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317739#discussion_r1629510487
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -36,15 +36,22 @@
> [...]
>  
>          installPhase = ''
>            runHook preInstall
>  
> +          lockfileVersion="$(yq -r .lockfileVersion pnpm-lock.yaml)"
> +          if [[ ''${lockfileVersion:0:1} != ${lib.versions.major pnpm.version} ]]; then
> +            echo "ERROR: lockfileVersion in pnpm-lock.yaml is not matching the provided pnpm major version!"
> +            exit 1

Some packages have older pnpm lockfile versions, but build just fine with pnpm_9. Maybe lockfile version mismatch should be only a warning?

An example is stylelint-lsp:

https://github.com/bmatcuk/stylelint-lsp/blob/3f9290571efd4f52bb1751587c9bce68fc182c16/pnpm-lock.yaml#L1
