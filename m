From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker: drop
Date: Thu, 10 Jul 2025 17:42:55 +0000
Message-ID: <424038.rc2198322914@nixpkgs.nixlore.dev>
In-Reply-To: <424038.patch.008c9eea9a5b@nixpkgs.nixlore.dev>
References: <424038@nixpkgs.nixlore.dev> <424038.patch.008c9eea9a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424038#discussion_r2198322914
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -8,56 +8,68 @@
> [...]
> +
> +      configurePhase = ''
> +        runHook preConfigure
> +
> +        bun install --no-progress --frozen-lockfile
> +        # patchShebangs doesn't work
> +        substituteInPlace node_modules/.bin/{vite,tsc} \
> +          --replace-fail "/usr/bin/env node" "${nodejs-slim_latest}/bin/node"

`patchShebangs` does work, just not on a symlink:

```suggestion
        substituteInPlace node_modules
```
