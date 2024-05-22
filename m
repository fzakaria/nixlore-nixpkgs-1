From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Wed, 22 May 2024 21:32:54 +0000
Message-ID: <290715.rc1610677387@nixpkgs.nixlore.dev>
In-Reply-To: <290715.patch.c704c029566a@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.patch.c704c029566a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1610677387
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -310,6 +310,64 @@ See `node2nix` [docs](https://github.com/svanderburg/node2nix) for more info.
> [...]
> +    hash = "...";
> +  };
> +})
> +```
> +
> +NOTE: It is highly recommended to use a pinned version of pnpm (i.e. `pnpm_8` or `pnpm_9`), to increase future reproducibility.
> +
> +In case you are patching `package.json` or `pnpm-lock.yaml`, make sure to pass `finalAttrs.patches` to the function as well.

Maybe this will be a bit clearer:

```suggestion
In case you are patching `package.json` or `pnpm-lock.yaml`, make sure to `inherit (finalAttrs) patches` when calling `fetchDeps`.
```
