From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kbd: split man & scripts outputs
Date: Wed, 25 Jun 2025 16:19:01 +0000
Message-ID: <417804.rc2167119476@nixpkgs.nixlore.dev>
In-Reply-To: <417804.patch.298d39ede3dd@nixpkgs.nixlore.dev>
References: <417804@nixpkgs.nixlore.dev> <417804.patch.298d39ede3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417804#discussion_r2167119476
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -19,9 +19,8 @@
>  - `gentium` package now provides `Gentium-*.ttf` files, and not `GentiumPlus-*.ttf` files like before. The font identifiers `Gentium Plus*` are available in the `gentium-plus` package, and if you want to use the more recently updated package `gentium` [by sil](https://software.sil.org/gentium/), you should update your configuration files to use the `Gentium` font identifier.
>  - `space-orbit` package has been removed due to lack of upstream maintenance. Debian upstream stopped tracking it in 2011.
>  - `command-not-found` package is now disabled by default; it works only for nix-channels based systems, and requires setup for it to work.
> -
>  - Derivations setting both `separateDebugInfo` and one of `allowedReferences`, `allowedRequistes`, `disallowedReferences` or `disallowedRequisites` must now set `__structuredAttrs` to `true`. The effect of reference whitelisting or blacklisting will be disabled on the `debug` output created by `separateDebugInfo`.
> -
> +- `kbd` package's `outputs` now include a `man` and `unicodeScripts` outputs. The `unicode_start` and `unicode_stop` Bash scripts are now part of the `unicodeScripts` output, allowing most usages of the `kbd` package to not pull in `bash`.

This might not be true, because earlier the dependency also came via running gzip with `shell()` in the C code. See https://github.com/NixOS/nixpkgs/pull/391836/files#diff-8baaf5748a3bdebc26cce5b5bf4d3b5b4123ecce89d95caa31a13467294583ecR126

Did you check whether this is true?
