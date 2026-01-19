From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Mon, 19 Jan 2026 21:22:32 +0000
Message-ID: <380691.c3770155643@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#issuecomment-3770155643
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We get:
> > ```
> > Much faster execution time - updating all plugins takes less than my git status (at that moment). Without cache, it takes only 4 minutes (compared to the old script that executed in ~1h or more). With a warm cache, it is 10 seconds.
> > ```
> 
> I run it very often and it never takes that long, but optimizations are appreciated. Don't think it requires an out of tree solution for that.
> 
> > ```
> > Much much much better UX and DX (just run the --help command and see what I am talking about)
> > ```
> 
> I did like the cli interface and progress last time I remember running this version.
> 
> > ```
> > Support for metadata. Now there is also a description, link to homepage, license, and properly formatted version ({tag}-unstable-{date})
> > ```
> 
> Extra metadata is always nice. But, I felt like the desire for a few extra pieces of information from github made decisions to do shortcuts (ie cut other providers instead of just deal with missing information on some plugins)
> 
> > ```
> > Infinite room for easier implementation of new features - the old script is impossible to modify without breaking something and losing all hair.
> > ```
> 
> This doesn't ring true to me when it's an out of tree solution that is depended on, imo. I've already been playing around recently without updating/fixing the existing script and doing it in smaller reviewable chunks.
> 
> > ```
> > (in the next PR) fetching latest git tags instead of commit! This was almost impossible to implement before, but it is now already implemented in https://github.com/PerchunPak/nixpkgs-updaters-library/pull/2 (thanks @khaneliman!). I just need to put a few function calls to enable it for Vim plugins, but I would prefer to do this in a separate PR.
> > ```
> 
> This is something I still would like to address too. I feel like one of the biggest misses is not respecting plugins that use releases/versioning to signal they are ready for distribution.
> 
> > ```
> > In the future, we may automatically get new features and bugfixes that I could implement in nupd. For example, https://github.com/PerchunPak/nixpkgs-updaters-library/pull/2 or https://github.com/NixOS/nixpkgs/pull/481733 which requires zero changes to the script.
> > ```
> 
> This is actually a worry for me and not seen as a positive. In tree will be more susceptible to surprising changes from a dependency instead of being in control of itself entirely.
> 
> > We lose:
> > ```
> > Automatic run of nvim-treesitter grammars updater when nvim-treesitter itself updates. I don't really see this feature as that important, if we can do vim-plugins-updater update && nvim-treesitter-updater update. Alternatively, we can just introduce writeShellScript with the alias.
> > ```
> 
> This still seems like a quick fix and doesn't need to be lost.
> 
> > ```
> > Referencing the plugin by its name. It was possible because nixpkgs-plugin-update's function for parsing the CLI argument had access to the output file. Right now, I do not want to give the current function that access and want to keep it very simple. Added this in https://github.com/NixOS/nixpkgs/pull/481733
> > ```
> 
> Thank you for adding that, i much prefer using the name instead of remember where a plugin came from (since it shouldn't matter to the caller of the script)
> 
> > ```
> > Support for non-GitHub plugins in the updater script. There are only 26 non-GitHub Vim plugins in nixpkgs, and adding support for every possible Git hosting platform is too big a maintenance burden. Remember that this rewrite also fetches all metadata for the plugin. It is much easier and better to package those plugins in non-generated and update them using nix-update. It's either we lose metadata info for non-GitHub plugins or just package them manually
> > ```
> 
> I view this is a thing we should probably revert, and address the limitation of, in any proposed updater. At the time, I just wanted to not make you feel like you were wasting time and keep things merging to keep morale up. But, over time it feels like it goes against the entire purpose of the `non-generated` folder structure. It should be reserved for plugins that require real builds that should have cached artifacts or need manual version pinning behavior that the updater can't handle. Preferably, we would just have an updater that properly supports versioning and we can move them back into the set (like we do for luaPackages).
> 
> > ```
> > Auto-commit. Personally, I hate that feature. But I can add a print at the end with git commit commands (committing it from nix devshell sets author to an empty string, so I don't really see the reason to execute it automatically). But what to print when the user updates multiple plugins?
> > ```
> 
> Auto committing is very convenient and not sure why you would hate that... when I run all my various ecosystem updaters in nixpkgs I want it all committed with proper commit conventions and descriptions, ready to push.
> 
> > ```
> > An infinite number of sketchy bugs that are hidden everywhere (yes, I do hate nixpkgs-plugin-update).
> > ```
> 
> For something I run very often for adding, updating single and batch plugins for both `vimPlugins` and `luaPackages`... I don't think there's anything crazy hiding in the small amount of python we have. From the refactoring branch I have, there's mostly just dead code / redundant stuff that can be simplified.
> 
> I echo [#481439 (comment)](https://github.com/NixOS/nixpkgs/pull/481439#issuecomment-3768638847) in that it doesn't feel like a clear "win" to migrate to an out of tree source controlled by a single person. That's been one of my biggest mental hurdles to this when the other, simpler, option of just bringing the changes in tree, from the library that started as "easier to develop out of tree".

I agree with @khaneliman comments. Starting to rely on an external library maintained by a single person looks like switching to a far less robust solution.
Thank you for putting a lot of energy into this @PerchunPak, but I think that there might be a better way.
