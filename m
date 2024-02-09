From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Fri, 09 Feb 2024 23:24:48 +0000
Message-ID: <287593.rc1484888201@nixpkgs.nixlore.dev>
In-Reply-To: <287593.patch.445d7f2f8252@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev> <287593.patch.445d7f2f8252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#discussion_r1484888201
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +      runHook postBuild
> +    '';
> +
> +    dontInstall = true;
> +
> +    outputHashMode = "recursive";
> +    outputHash = "sha256-IOrW26Nq+9PYWlzUSpPBfkv3jzs5VlfF0JVFaUCDMmw=";
> +  };

So at least we're not using an FOD to store the `pnpm` dependencies. But I still worry that the output is not bit-for-bit reproducible.

My recommendation is to:
1. Try to use `pnpm-export` and use `buildNpmPackage` or `mkYarnPackage`.
2. If `pnpm-export` doesn't work, just generate a lock file manually.

In either case, this would mean vendoring the lock file to the repository.
