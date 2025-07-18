From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Fri, 18 Jul 2025 11:53:11 +0000
Message-ID: <425068.rc2215864373@nixpkgs.nixlore.dev>
In-Reply-To: <425068.rc2215823666@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.rc2215823666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2215864373
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -940,7 +940,9 @@ Update scripts are to be invoked by the [automatic package update script](../mai
>  You can run `nix-shell maintainers/scripts/update.nix` in the root of Nixpkgs repository for information on how to use it.
>  `update.nix` offers several modes for selecting packages to update, and it will execute update scripts for all matched packages that have an `updateScript` attribute.
>  
> -Each update script will be passed the following environment variables:
> +Update scripts will be run inside the [Nixpkgs development shell](../shell.nix),
> +providing access to some useful tools for CI.
> +Furthermore each update script will be passed the following environment variables:

Hm, the [contribution guidelines](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line) don't mention "semantic line breaks" at all:

> Put each sentence in its own line. This makes reviews and suggestions much easier, since GitHub's review system is based on lines. It also helps identifying long sentences at a glance.

Especially the last part wrt to long sentences won't apply with this split.

This guideline has lead to #421062, which made all sentences in these files strictly "one per line". This means the whole file is right now "one sentence per line" - except this one sentence, after this PR.
