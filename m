From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: add darwin support
Date: Sun, 18 May 2025 20:15:58 +0000
Message-ID: <406307.rc2094616557@nixpkgs.nixlore.dev>
In-Reply-To: <406307.rc2090113876@nixpkgs.nixlore.dev>
References: <406307@nixpkgs.nixlore.dev> <406307.rc2090113876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406307#discussion_r2094616557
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

As discussed on Discord, I believe this should actually just be `kill 0` for all platforms. AFAICT `kill $PPID` only works on linux because of the sandbox (that causes the command to fail with an error which `set -e` causes the builder to exit, and presumably that causes the pid namespace to get torn down), xargs does not proactively kill its spawned processes when it dies.

If you do use `kill 0`, that signals the entire process group, which is going to include the shell itself since it's a non-interactive shell (which means job control defaults to off). If you want just the xargs process tree to shut down you can enable job control first with `set -m`, that way the xargs pipeline will be its own process group and the `kill 0` will only affect it, at which point bash's `set -e` behavior will take over. So doing this really just depends on whether there's any benefits to log output (or whether Nix cares at all about whether the builder exits with a code or a signal).
