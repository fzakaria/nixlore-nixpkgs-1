From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: add darwin support
Date: Sun, 18 May 2025 20:44:48 +0000
Message-ID: <406307.rc2094622107@nixpkgs.nixlore.dev>
In-Reply-To: <406307.rc2090113876@nixpkgs.nixlore.dev>
References: <406307@nixpkgs.nixlore.dev> <406307.rc2090113876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406307#discussion_r2094622107
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -74,6 +82,28 @@ let
> [...]
> +            # will at least guarantee that the iteration
> +            # will be stopped.
> +            #
> +            # (Yes, technically we can just keep the `kill`
> +            # command so that xargs dies and then the pending
> +            # chunks will finish, but I'd rather just do this
> +            # if it's going to have the same effect anyways.)
> +            exit 255

`set -m` just enables job control monitor mode, which makes every pipeline get its own process group (and bash will print a line when background jobs exit). It shouldn't actually hurt anything, it just makes bash behave a bit more like interactive mode. and you can presumably turn it off again after the xargs finishes if you like.

I'm not sure what you mean about explicitly detecting whether the `xargs` pipeline was killed? If job control is enabled, the `kill 0` will just kill `xargs` (and `seq` if it hasn't already finished) and its child processes, and bash will treat that as an error and exit (due to `set -e`). If you want to intercept that, you can wrap the xargs pipeline in an `if` or add a `||` after and test the status code (and a code over 128 indicates a signal, where the signal number is the exit status minus 128, e.g. SIGTERM is 143). But normal errexit behavior should be fine here? It's what you get with `kill $PPID` already.
