From: "darbster145" <darbster145@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Mon, 11 Nov 2024 03:47:47 +0000
Message-ID: <347222.c2467175283@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2467175283
X-GitHub-Login: darbster145
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @youwen5 How did you get it built on asahi? I am trying but I am getting the build error others have gotten with not being able to find zen-components.
> > > ```
> > > error: builder for '/nix/store/7r8h6yc1n19xih6w6m50kprwjni5gqj1-source.drv' failed with exit code 1;
> > >        last 25 log lines:
> > >        > Submodule 'l10n' (https://github.com/zen-browser/l10n-packs) registered for path 'l10n'
> > >        > Submodule 'src/browser/base/content/zen-components' (https://github.com/zen-browser/components) registered for path 'src/browser/base/content/zen-components'
> > >        > Cloning into '/nix/store/ildnmyw62ps4fpaqk7lvayrrb5mgpk9q-source/l10n'...
> > >        > remote: Enumerating objects: 406, done.
> > >        > remote: Counting objects: 100% (406/406), done.
> > >        > remote: Compressing objects: 100% (204/204), done.
> > >        > remote: Total 406 (delta 163), reused 306 (delta 104), pack-reused 0 (from 0)
> > >        > Receiving objects: 100% (406/406), 192.91 KiB | 936.00 KiB/s, done.
> > >        > Resolving deltas: 100% (163/163), done.
> > >        > Cloning into '/nix/store/ildnmyw62ps4fpaqk7lvayrrb5mgpk9q-source/src/browser/base/content/zen-components'...
> > >        > fatal: could not read Username for 'https://github.com': No such device or address
> > >        > fatal: clone of 'https://github.com/zen-browser/components' into submodule path '/nix/store/ildnmyw62ps4fpaqk7lvayrrb5mgpk9q-source/src/browser/base/content/zen-components' failed
> > >        > Failed to clone 'src/browser/base/content/zen-components'. Retry scheduled
> > >        > Cloning into '/nix/store/ildnmyw62ps4fpaqk7lvayrrb5mgpk9q-source/src/browser/base/content/zen-components'...
> > >        > fatal: could not read Username for 'https://github.com': No such device or address
> > >        > fatal: clone of 'https://github.com/zen-browser/components' into submodule path '/nix/store/ildnmyw62ps4fpaqk7lvayrrb5mgpk9q-source/src/browser/base/content/zen-components' failed
> > >        > Failed to clone 'src/browser/base/content/zen-components' a second time, aborting
> > >        > Cloning into '/nix/store/ildnmyw62ps4fpaqk7lvayrrb5mgpk9q-source/src/browser/base/content/zen-components'...
> > >        > fatal: could not read Username for 'https://github.com': No such device or address
> > >        > fatal: clone of 'https://github.com/zen-browser/components' into submodule path '/nix/store/ildnmyw62ps4fpaqk7lvayrrb5mgpk9q-source/src/browser/base/content/zen-components' failed
> > >        > Failed to clone 'src/browser/base/content/zen-components'. Retry scheduled
> > >        > Cloning into '/nix/store/ildnmyw62ps4fpaqk7lvayrrb5mgpk9q-source/src/browser/base/content/zen-components'...
> > >        > fatal: could not read Username for 'https://github.com': No such device or address
> > >        > fatal: clone of 'https://github.com/zen-browser/components' into submodule path '/nix/store/ildnmyw62ps4fpaqk7lvayrrb5mgpk9q-source/src/browser/base/content/zen-components' failed
> > >        > Failed to clone 'src/browser/base/content/zen-components' a second time, aborting
> > >        For full logs, run 'nix log /nix/store/7r8h6yc1n19xih6w6m50kprwjni5gqj1-source.drv'.
> > > error: 1 dependencies of derivation '/nix/store/6n63kq7qpbh6zbh72j3fz28g935088h2-zen-browser-unwrapped-1.0.1-a.12.drv' failed to build
> > > ```
> > 
> > 
> > Sorry, I should've clarified that it needs some modifications. The Zen Browser developer deleted the repo `zen-browser/components` and moved it into the main tree, so all versions of Zen ≤ 1.0.1-a.17 fail to build because they all reference a git submodule whose remote no longer exists.
> > I was able to build mine by editing the derivation to build the Twilight release instead.
> > I believe the latest release `1.0.1-a.18` should be able to build, just pull https://github.com/youwen5/nixpkgs/tree/youwen5/zen-browser, then run this in the root directory:
> > ```shell
> > nix-shell maintainers/scripts/update.nix --argstr package zen-browser-unwrapped
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > This should update it to the latest revision, then `nix build .#zen-browser` as usual. It takes a TON of memory, my 16GB M1 Pro macbook is not enough. It will crash while compiling some Rust libs. I temporarily added 32GB of swap and then built it in a TTY to avoid terminal emulator and GUI issues when memory is maxed out. It took around 40-50 minutes iirc.
> 
> Sweet, thanks for the advice. I was able to get it built on your fork on a M1 Macbook Pro 10 core and 32gb RAM. Max ram usage I saw was 28gb and took about 40 minutes. Looking forward to getting this merged. Now I am going to see if I can get this built on darwin.

Still trying to figure out the darwin build. In the mean time, I created a flake that fetches and installs the .dmg if anyone is interested https://github.com/darbster145/zen-browser-darwin
