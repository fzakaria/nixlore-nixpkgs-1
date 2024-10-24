From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Thu, 24 Oct 2024 09:50:30 +0000
Message-ID: <350751.rc1814661008@nixpkgs.nixlore.dev>
In-Reply-To: <350751.patch.09cec0f560e3@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev> <350751.patch.09cec0f560e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#discussion_r1814661008
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -428,7 +428,26 @@ NOTE: It is highly recommended to use a pinned version of pnpm (i.e. `pnpm_8` or
> [...]
> +  src = ...;
> +
> +  pnpmInstallFlags = ["--shamefully-hoist"]
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit (finalAttrs) pnpmInstallFlags;
> +  };
> +})

nixfmt and add missing `;` to `pnpmInstallFlags`

```suggestion
{
  pnpm,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "foo";
  version = "0-unstable-1980-01-01";

  src = ...;

  pnpmInstallFlags = [ "--shamefully-hoist" ];

  pnpmDeps = pnpm.fetchDeps {
    inherit (finalAttrs) pnpmInstallFlags;
  };
})
```
