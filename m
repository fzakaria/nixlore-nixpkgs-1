From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Wed, 22 May 2024 21:29:24 +0000
Message-ID: <290715.rc1610674646@nixpkgs.nixlore.dev>
In-Reply-To: <290715.patch.c704c029566a@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.patch.c704c029566a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1610674646
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -310,6 +310,64 @@ See `node2nix` [docs](https://github.com/svanderburg/node2nix) for more info.
> [...]
>  
> +### pnpm {#javascript-pnpm}
> +
> +Pnpm is available as the top-level package `pnpm`. Additionally, there are variants pinned to certain major versions, like `pnpm_8` and `pnpm_9`.
> +
> +When packaging an application that includes a `pnpm-lock.yaml`, you need to fetch the pnpm store for that project using a fixed-output-derivation. The `pnpm` derivations come with a `fetchDeps` function and a `configHook` setup hook respectively.
> +
> +A package containing a `package.json` and a `pnpm-lock.yaml` can be packaged like this:

Minor rephrasing:

```suggestion
When packaging an application that includes a `pnpm-lock.yaml`, you need to fetch the pnpm store for that project using a fixed-output-derivation. The functions `pnpm_8.fetchDeps` and `pnpm_9.fetchDeps` can create this pnpm store derivation. In conjunction, the setup hooks `pnpm_8.configHook` and `pnpm_9.configHook` will tell `pnpm` to use the above prefetched dependencies store. Here is an example for a package that contains a `package.json` and a `pnpm-lock.yaml` files using the above `pnpm_` attributes:
```
