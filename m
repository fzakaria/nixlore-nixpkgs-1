From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Wed, 31 Jul 2024 02:34:13 +0000
Message-ID: <330589.rc1697815307@nixpkgs.nixlore.dev>
In-Reply-To: <330589.rc1697791893@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.rc1697791893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1697815307
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/trivial.nix b/pkgs/applications/editors/emacs/build-support/trivial.nix
> @@ -2,9 +2,19 @@
> [...]
> +{ pname
> +, version
> +, src
> +, ...
> +}@args:
> +
> +{
>    buildPhase = ''

I'm unfamiliar with emacs packages, so commenting on the indispensability of the "key component" phases might be difficult.

A (counter) example for `buildGoModule` is that `apptainer` and `singularity` use the `make` and `make install` instead of `go build` and Golang-specific installation.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/singularity/generic.nix#L275-L285

> Instead of ignoring `args.buildPhase`, maybe it is better to emit a warning at eval time

It is worth mentioning that such warnings are not suppressible (one can catch `throw`- based errors with `tryEval`, but not the warnings) and will appear when people `nix search` anything.
