From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.{spacevim,SpaceVim}: point to spacevim; spacevim: 1.8.0 -> 2.3.0
Date: Tue, 26 Nov 2024 22:09:30 +0000
Message-ID: <359304.c2502034311@nixpkgs.nixlore.dev>
In-Reply-To: <359304@nixpkgs.nixlore.dev>
References: <359304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359304#issuecomment-2502034311
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, we have multiple (Neo)Vim distributions in vimPlugins, so I don't see this as a problem.
> 
> I do see this as a problem, for all distributions. (Neo)Vim distributions are not plugins. Keeping distributions in a set of plugins is bad UX.
> 

I know a couple distros that are moving towards a plugin based distribution to leverage the way users actually manage their configs instead of the overhead and complexity of doing it outside your plugin manager. 

> > I would rather point users to auto-updatable version
> 
> I don't think this is a good approach. With that reasoning, we could move neovim itself to `vimPlugins`. Instead, we should ensure the packages can be [updated by the r-ryantm bot](https://github.com/NixOS/nixpkgs/pulls/r-ryantm). Or, we could move them to a `vimDistributions` attrset and extend the updater script to also update the sources there.
> 

If a distribution is actually an involved process to get up and running, maybe.. but they're more than likely just a curation of plugins and configurations with some plugins for QOL things. 

> > Note that top-level spacevim and vimPlugins.SpaceVim point to the same repository.
> 
> Does `vimPlugins.SpaceVim` actually work? I can only find the generated package, but nothing in the overrides. The top-level `SpaceVim` package has quite a bit of build logic that I can't find anywhere for the `vimPlugins` version. The [quick start guide](https://spacevim.org/quick-start-guide/) indicates that there is some build logic needed to get it working.
> 

I haven't tried using it, but there are overrides added to fix check failures in https://github.com/NixOS/nixpkgs/pull/359307/files#diff-f1dfa85814fd1fb6e8b26a9c4b4f28585ba1020401c12600e17e781a931daadbR2427-R2437 I had never heard of it, so I don't know how popular it is.. 

> > The top-level package hasn't been updated for almost four years
> 
> If this is the case, and if `vimPlugins.SpaceVim` indeed does not work, that would be a strong indicator that no Nix users are actually using SpaceVim anymore. I would then suggest to ping the package maintainer and remove both packages.

I'm not sure I see the benefit in just removing instead of redirecting to use the vim plugin that is being updated.
