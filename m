From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Wed, 31 Jul 2024 03:28:06 +0000
Message-ID: <330589.rc1697845000@nixpkgs.nixlore.dev>
In-Reply-To: <330589.rc1697791893@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.rc1697791893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1697845000
X-GitHub-Login: jian-lin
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

> > Instead of ignoring `args.buildPhase`, maybe it is better to emit a warning at eval time
> 
> It is worth mentioning that such warnings are not suppressible (one can catch `throw`- based errors with `tryEval`, but not the warnings) and will appear when people `nix search` anything.

Presumably no elisp packages in Nixpkgs need their own `buildPhase` so such warnings are only seen by a small amount users with third party packages.

Note that a new argument can be easily introduced to control that warning.

> I am not sure if we should outsmart the user here.
You argue that there is an alternative overriding route for those really interested in shooting their own feet, but arguably this is more complicated.

👍

>  I would consider overriding the whole phase as a "use at your own risk" feature, even without additional warnings.

👍 I feel the same now.
