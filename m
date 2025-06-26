From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kbd: split man & scripts outputs
Date: Thu, 26 Jun 2025 06:21:40 +0000
Message-ID: <417804.rc2168237484@nixpkgs.nixlore.dev>
In-Reply-To: <417804.rc2167119476@nixpkgs.nixlore.dev>
References: <417804@nixpkgs.nixlore.dev> <417804.rc2167119476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417804#discussion_r2168237484
X-GitHub-Login: doronbehar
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

> This might not be true, because earlier the dependency also came via running gzip with `shell()` in the C code. See https://github.com/NixOS/nixpkgs/pull/391836/files#diff-8baaf5748a3bdebc26cce5b5bf4d3b5b4123ecce89d95caa31a13467294583ecR126
> 
> Did you check whether this is true?

Yes. Here are the references of the `.out` output:

```
/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66
/nix/store/6ag5dhk7sma61p6vl0kazfmpbrq08nqh-gzip-1.14
/nix/store/ikfwx7kbwz9zr7fziiac7f57jgbh3bnv-xz-5.8.1-bin
/nix/store/k8d3qrw7hss3ynyfvgj1fkkfbbzh874k-zstd-1.5.7-bin
/nix/store/ykdv4id6893gmkqwdmbimq237c1xqvq7-bzip2-1.0.8-bin
/nix/store/1sa3aya4lvsx7nq81b3igkr2mbh7g9yk-kbd-2.7.1
```
