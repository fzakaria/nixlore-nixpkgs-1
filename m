From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Sun, 11 Jan 2026 00:52:17 +0000
Message-ID: <423686.rc2679125314@nixpkgs.nixlore.dev>
In-Reply-To: <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2679125314
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    nodejs-slim_22
> +    pnpm_10.configHook
> +    jq
> +    makeWrapper
> +  ];

The "syntax" for pnpm deps has recently changed, can you rebase and update it? Also bumping the fetcher version would be nice as the latest is more storage efficient, after this change the hash would also change.

```suggestion
  pnpmDeps = fetchPnpmDeps {
    inherit (finalAttrs) pname version src;
    pnpm = pnpm_10;
    fetcherVersion = 3;
    hash = "sha256-SBFSLz5KQ6w9PP6KF08n02h5/ug070jx3x5mPxdq+4k=";
  };

  nativeBuildInputs = [
    nodejs-slim_22
    pnpmConfigHook
    pnpm_10
    jq
    makeWrapper
  ];
```
