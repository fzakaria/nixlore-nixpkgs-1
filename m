From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: require to specify the purpose of the patch
Date: Sat, 14 Jun 2025 16:17:12 +0000
Message-ID: <416157.rc2147014242@nixpkgs.nixlore.dev>
In-Reply-To: <416157.rc2147013100@nixpkgs.nixlore.dev>
References: <416157@nixpkgs.nixlore.dev> <416157.rc2147013100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416157#discussion_r2147014242
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -521,6 +521,9 @@ When using the `patches` parameter to `mkDerivation`, make sure the patch name c
>  >
>  > See [Versioning](#versioning) for details on package versioning.
>  
> +No matter which method you take to include the patch, you _must_ state the purpose of the patch clearly, either by adding a comment above it, or by setting the filename of the patch.
> +A good explanation _should_ state what the fix addresses and, if not self-explanatory, how it resolves the issue. For example, "fix gcc14 build by adding missing includes".

`state clearly` -> `clearly state` in your suggestion?

Maybe leave out the `for example` in the dropping sentence. If it's useful beyond, cool - but that's the very valid main reason (?).

Also removing a redundant `and` before `_how_`.

```suggestion
Regardless on how the patch is included, you MUST clearly state the purpose of the patch. This is for other maintainers to be able to determine when a patch may be dropped. This could either be achieved with a comment or with an appropriate filename/`name`. A good explanation SHOULD state _what_ the patch fixes and, if not already self-explanatory, _how_ it resolves the issue. For example: _"add missing include, fix gcc14 build"_.
```
