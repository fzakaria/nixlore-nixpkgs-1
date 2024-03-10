From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildDotnetModule` interprets the `executables` argument unexpectedly (installs all executables when `executables` is an empty list)
Date: Sun, 10 Mar 2024 07:16:46 +0000
Message-ID: <294661.c1987115825@nixpkgs.nixlore.dev>
In-Reply-To: <294661@nixpkgs.nixlore.dev>
References: <294661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294661#issuecomment-1987115825
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Additional context
> 
> In the definition of `buildDotnetModule`, the `preFixup` phase has something like this:
> 
> ```shell
> if [ "${executables}" ]; then
> ```

The code is actually

```bash
if [ "${executables-}" ]; then
```

which means [if `executables` is _unset or null_](https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html), then this results in the `empty` string and the alternative code path is executed.

What I don't see is why `executables` would be either in this case...
