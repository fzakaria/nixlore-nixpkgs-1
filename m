From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 05 May 2024 14:28:06 +0000
Message-ID: <290715.rc1590328144@nixpkgs.nixlore.dev>
In-Reply-To: <290715.r2039705620@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.r2039705620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1590328144
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  pnpms = builtins.mapAttrs (_: value: nodePackages.pnpm.overrideAttrs value) pinnedVersions;
> +
> +  mkFetchPnpmDeps = version: let
> +    pnpm = pnpms.${version};

```suggestion
  mkFetchPnpmDeps = lockfileVersion: let
    pnpm = pnpmVersionFor.${lockfileVersion};
```
