From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nondeterministic ordering in Python 'dist-info/RECORD' files
Date: Mon, 07 Apr 2025 15:54:43 +0000
Message-ID: <384708.c2783845881@nixpkgs.nixlore.dev>
In-Reply-To: <384708@nixpkgs.nixlore.dev>
References: <384708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384708#issuecomment-2783845881
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, this is a bit of an 'it depends' situation: if those 157 things were triggered by your change to `wheel`, perhaps one of those 157 things _also_ has the `dist-info/RECORD` issue and it might be more lightweight to test with that instead of with pyqt5.
> 
> In this case you can `nix-store -q --tree $(nix-instantiate . -A python3Packages.pyqt5) | grep wheel` which shows the exact wheel derivation path used is /nix/store/vbhc0yldbn26pbg4lz9yb69r3yqaz0hh-python3.12-wheel-0.45.1.drv, and then `nix why-depends --all $(nix-instantiate . -A python3Packages.pyqt5) /nix/store/vbhc0yldbn26pbg4lz9yb69r3yqaz0hh-python3.12-wheel-0.45.1.drv` shows all paths from pyqt5 and wheel.
> 
> Then it's still matter trial and error to find one that might be more lightweight to test - for example I tried `python3Packages.calver`, `greenlet`, `pluggy`, `sip` and `trove-classifiers`, but these don't appear to have the problem... sometimes it's hard to avoid a bunch of rebuilds.

Nice, I'll try this approach. Thank you
