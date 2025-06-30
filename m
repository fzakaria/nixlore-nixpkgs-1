From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Mon, 30 Jun 2025 20:40:25 +0000
Message-ID: <419604.c3020620063@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3020620063
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-419604-9]$ opencode
> Error: Unexpected error, check log file at /home/repparw/.local/share/opencode/log/2025-06-30T201906.log for more details
> 24 |     "dist/extend.*",
>          ^
> warn: wildcard sideEffects are not supported yet, which means this package will be deoptimized
>    at /nix/store/a3vj4jd2hxrn9la7dqdfxbkc0w38qnqj-opencode-0.1.162-node-modules/node_modules/zod-openapi/package.json:24:5
> ```
> 
> ```
> INFO  2025-06-30T20:19:39 +38ms service=default version=dev args= opencode
> INFO  2025-06-30T20:19:39 +0ms service=app cwd=/nix/store/j07hs2cgvq44s49lb0b37z9s28afx4ky-opencode-0.1.162 creating
> INFO  2025-06-30T20:19:39 +0ms service=app git
> INFO  2025-06-30T20:19:39 +1ms service=bus type=storage.write subscribing
> INFO  2025-06-30T20:19:39 +0ms service=app name=bus registering service
> INFO  2025-06-30T20:19:39 +0ms service=format init
> INFO  2025-06-30T20:19:39 +0ms service=bus type=file.edited subscribing
> INFO  2025-06-30T20:19:39 +0ms service=config.hooks init
> INFO  2025-06-30T20:19:39 +0ms service=bus type=file.edited subscribing
> INFO  2025-06-30T20:19:39 +0ms service=bus type=session.idle subscribing
> INFO  2025-06-30T20:19:39 +0ms service=app name=provider registering service
> INFO  2025-06-30T20:19:39 +1ms service=app name=config registering service
> INFO  2025-06-30T20:19:39 +2ms service=config $schema=https://opencode.ai/config.json theme=system provider=[object Object] experimental=[object Object] loaded
> INFO  2025-06-30T20:19:39 +1ms service=models.dev refreshing
> INFO  2025-06-30T20:19:39 +0ms service=provider init
> INFO  2025-06-30T20:19:39 +1ms service=provider providerID=google-cloud-code found
> ERROR 2025-06-30T20:19:39 +3ms service=default name=Error message=Executable not found in $PATH: "go" fatal
> ```
> 
> should go be a dep?

~`opencode` is trying to build the tui with go, because it can't find it. When changing to `makeBinaryWrapper` I added~

~[delafthi/nixpkgs@dd48cb0/pkgs/by-name/op/opencode/package.nix#L39-L46](https://github.com/delafthi/nixpkgs/blob/dd48cb05a08a0f0c7f938b8aa544d3492de5926e/pkgs/by-name/op/opencode/package.nix#L39-L46)~

~and~

~[delafthi/nixpkgs@dd48cb0/pkgs/by-name/op/opencode/package.nix#L105-L109](https://github.com/delafthi/nixpkgs/blob/dd48cb05a08a0f0c7f938b8aa544d3492de5926e/pkgs/by-name/op/opencode/package.nix#L105-L109)~

~which should make the `tui` binary available.~

`opencode` is trying to run the tui with `go run` (see https://github.com/sst/opencode/blob/58baca2a5b8c8b40290069246f7800d4ae1d425c/packages/opencode/src/cli/cmd/tui.ts#L41), because it wasn't bundled with bun.
