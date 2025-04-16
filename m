From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update beeper 4.0.623 and add zh4ngx as maintainer
Date: Wed, 16 Apr 2025 00:31:01 +0000
Message-ID: <395624.c2807860152@nixpkgs.nixlore.dev>
In-Reply-To: <395624@nixpkgs.nixlore.dev>
References: <395624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395624#issuecomment-2807860152
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jshcmpbll just updated and rebased

> > @zh4ngx if you run this at the root of the repo in your working branch it should automatically fetch the new version and update the hash for you.
> > ```
> > nix-shell maintainers/scripts/update.nix --argstr package beeper
> > ```
> 
> I'm getting an error when I try to run the script:
> 
> ```shell
> nix-shell maintainers/scripts/update.nix --argstr package beeper
> 
> 
> Going to be running update for following packages:
>  - beeper-4.0.584
> 
> Press Enter key to continue...
> Running update for:
> Enqueuing group of 1 packages
>  - beeper-4.0.584: UPDATING ...
>  - beeper-4.0.584: ERROR
> 
> --- SHOWING ERROR LOG FOR beeper-4.0.584 ----------------------
> 
> error: attribute 'src' missing
>        at «string»:1:142:
>             1| let pkgs = (let tree = import ./.; in if builtins.isFunction tree then tree {} else tree); in pkgs.beeper.src.src.drvAttrs.outputHashAlgo or pkgs.beeper.src.src.drvAttrs.outputHash
>              |                                                                                                                                              ^
> error: attribute 'src' in selection path 'beeper.src.src.drvAttrs.outputHash' not found
> update-source-version: error: Couldn't evaluate old source hash from 'beeper.src.src'!
> 
> 
> --- SHOWING ERROR LOG FOR beeper-4.0.584 ----------------------
> The update script for beeper-4.0.584 failed with exit code 1
> ```
> 
> Do you think it has something to do with switching to `appimageTools.wrapAppImage`?

Fixed the issue by following the appimageTools guide and switching to `wrapType2`.
