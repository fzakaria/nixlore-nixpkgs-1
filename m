From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildDotnetModule` interprets the `executables` argument unexpectedly (installs all executables when `executables` is an empty list)
Date: Sun, 10 Mar 2024 08:17:25 +0000
Message-ID: <294661.c1987140309@nixpkgs.nixlore.dev>
In-Reply-To: <294661@nixpkgs.nixlore.dev>
References: <294661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294661#issuecomment-1987140309
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@itslychee It is expected that every executable is wrapped in the `else` block (the behavior when `executables` is unset). Something should be modified so that it enters the `if` block instead of the `else` block when `executables` is an empty list.

> The code is actually
> 
> ```shell
> if [ "${executables-}" ]; then
> ```
> 
> which means [if `executables` is _unset or null_](https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html), then this results in the `empty` string and the alternative code path is executed.
> 
> What I don't see is why `executables` would be either in this case...

@eclairevoyant Oh yes, I guess I need a pair of glasses (maybe just copy and paste next time).

If `executables` is unset or null in the shell script when it is an empty list in the nix, I guess the actual problem may be in the definition of `makeSetupHook`? An empty list becomes null somehow when `makeSetupHook` did the substitution, it seems. I have not debugged it, though.
