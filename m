From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] autobrr: add package/module/test for autobrr
Date: Fri, 02 Feb 2024 16:12:35 +0000
Message-ID: <283389.rc1476258863@nixpkgs.nixlore.dev>
In-Reply-To: <283389.r1859601841@nixpkgs.nixlore.dev>
References: <283389@nixpkgs.nixlore.dev> <283389.r1859601841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283389#discussion_r1476258863
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +    dontFixup = true;
> +    outputHashMode = "recursive";
> +    outputHash = "sha256-babKc60nuu+rfI5nnp7efvo4Z9Iz93CkH4qg7l3rRxA=";
> +  };

Until #231513 is resolved, we don't have a good user-story for `pnpm` in nixpkgs.

If upstream has a pre-built frontend packaged, I would suggest you use that for now.

Otherwise I would suggest manually generating a `package-lock.json`/`yarn.lock` and make use of `buildNpmPackage`/`mkYarnPackage` for now.

The reason being that this FOD will break when `pnpm` changes the format for its store...
