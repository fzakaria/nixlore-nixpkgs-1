From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: add darwin support
Date: Sun, 18 May 2025 20:24:07 +0000
Message-ID: <406307.rc2094618071@nixpkgs.nixlore.dev>
In-Reply-To: <406307.rc2090113876@nixpkgs.nixlore.dev>
References: <406307@nixpkgs.nixlore.dev> <406307.rc2090113876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406307#discussion_r2094618071
X-GitHub-Login: winterqt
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

> AFAICT `kill $PPID` only works on linux because of the sandbox

This would match the issue with the memory stats job that I observed and also bisected down to the Linux sandbox. Fun.

Thanks, I’ll give that a shot. I don’t think we want to `set -m` at least without somehow explicitly detecting whether the `xargs` pipeline was killed or not (which I’m not sure is possible?).
