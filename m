From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nondeterministic ordering in Python 'dist-info/RECORD' files
Date: Mon, 07 Apr 2025 14:50:05 +0000
Message-ID: <384708.c2783611555@nixpkgs.nixlore.dev>
In-Reply-To: <384708@nixpkgs.nixlore.dev>
References: <384708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384708#issuecomment-2783611555
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ah, that's a good hint: that means it'll build 157 things aside from pyqt5. This can be caused by 2 things: because your change triggered rebuilds further 'up the chain',
> 
> haha! I think this is it, so I created a patch for wheel because setuptools depends on it then I tried to build pyqt5. is there a better way to do this? 🤔

Hmm, this is a bit of an 'it depends' situation: if those 157 things were triggered by your change to `wheel`, perhaps one of those 157 things *also* has the `dist-info/RECORD` issue and it might be more lightweight to test with that instead of with pyqt5. 

In this case you can `nix-store -q --tree $(nix-instantiate . -A python3Packages.pyqt5) | grep wheel` which shows the exact wheel derivation path used is /nix/store/vbhc0yldbn26pbg4lz9yb69r3yqaz0hh-python3.12-wheel-0.45.1.drv, and then `nix why-depends --all $(nix-instantiate . -A python3Packages.pyqt5) /nix/store/vbhc0yldbn26pbg4lz9yb69r3yqaz0hh-python3.12-wheel-0.45.1.drv` shows all paths from pyqt5 and wheel.

Then it's still matter trial and error to find one that might be more lightweight to test - for example I tried `python3Packages.calver`, `greenlet`, `pluggy`, `sip` and `trove-classifiers`, but these don't appear to have the problem... sometimes it's hard to avoid a bunch of rebuilds.

> > or because you're starting with a commit that relies on some derivations that haven't been built by Hydra yet. The former is sometimes impossible to avoid. For the latter, make sure you're not basing your changes on the `master` branch of nixpkgs, but use a branch like `nixos-unstable` instead. Could you share your branch?
> 
> Yes my branch is based of master, let me switch to `nixos-unstable` and test again.

That sounds like a good idea in any case!
