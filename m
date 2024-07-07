From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpm.fetchDeps: Add workspace and custom pnpm config commands support
Date: Sun, 07 Jul 2024 07:43:08 +0000
Message-ID: <323493.rc1667630008@nixpkgs.nixlore.dev>
In-Reply-To: <323493.rc1666851777@nixpkgs.nixlore.dev>
References: <323493@nixpkgs.nixlore.dev> <323493.rc1666851777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323493#discussion_r1667630008
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -375,6 +373,54 @@ Assuming the following directory structure, we can define `sourceRoot` and `pnpm
> [...]
> +  ...
> +}
> +```
> +
> +The above would make the fetchDeps call only install dependencies for the `@astrojs/language-server` workspace package.
> +Note that you do not to set `sourceRoot` to make this work.
> +
> +Usually in such cases, you'd want to use `pnpm --filter=$pnpmWorkspace build` to build your project, as `npmHooks.npmBuildHook` will probably won't work. A `buildPhase` based on the following example will probably fit most workspace projects:

> Why can't we detect pnpmWorkspace and set that automatically in the hook?

See my comment regarding the `pnpm.buildHook` idea below.
