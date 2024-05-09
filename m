From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Thu, 09 May 2024 01:55:58 +0000
Message-ID: <290715.rc1594874144@nixpkgs.nixlore.dev>
In-Reply-To: <290715.r2047020806@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.r2047020806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1594874144
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +          name = "pnpm-config-hook";
> +          propagatedBuildInputs = [ pnpm ];
> +        } ./pnpm-config-hook.sh;
> +
> +      __functor = self: self.fetchPnpmDeps;
> +    };
> +
> +  mkFetchPnpmDepsAttrs = fnVersion: pnpm: nameValuePair "fetchPnpmDeps${toString fnVersion}" (mkFetchPnpmDeps pnpm);

i would strongly suggest going back to the original naming scheme of lockfile version -- or alternative, use the pnpm version
using the really arbitrary index of a version in a list gives callers no real information on what that variant is for
