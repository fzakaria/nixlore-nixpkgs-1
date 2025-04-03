From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.tidymodels fails to load
Date: Thu, 03 Apr 2025 16:48:52 +0000
Message-ID: <395585.c2776397614@nixpkgs.nixlore.dev>
In-Reply-To: <395585@nixpkgs.nixlore.dev>
References: <395585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395585#issuecomment-2776397614
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fine to delete those. That or something like that is probably interfering with the package set from the flake/shell.

Does `.libPaths()` show multiple versions? Or just the one at 1.1.4? I guess I'd also check if ` R -e "packageVersion('rlang')"` shows something different too v.s. what RStudio reports. I have just one, but maybe the path yours reports will help figure out where this library is being pulled from.

```
> .libPaths()[grep("rlang", .libPaths())]
[1] "/nix/store/q5j81dma5gaj56vkdwg2qqgg1wrxbq36-r-rlang-1.1.5/library"
```
I'd also be curious if this line in your nix-info printout means nixpkgs versions are mixed somewhere: `channels(root): "nixos-23.11"` but my guess is that shouldn't be the issue here.
