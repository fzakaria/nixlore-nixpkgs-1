From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zsh-fzf-tab
Date: Tue, 28 Nov 2023 10:45:56 +0000
Message-ID: <270575.c1829562270@nixpkgs.nixlore.dev>
In-Reply-To: <270575@nixpkgs.nixlore.dev>
References: <270575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270575#issuecomment-1829562270
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There have been various succesfully builds of this recently, as even though I usually delete garbage over 14 days I have this:
```
ls /nix/store/*-zsh-fzf-tab-unstable-2023-06-11/share/fzf-tab/modules/Src/aloxaf/fzftab.so
/nix/store/5iy4ckvapcc1zr11daxhk5cdcygbkr6j-zsh-fzf-tab-unstable-2023-06-11/share/fzf-tab/modules/Src/aloxaf/fzftab.so
/nix/store/663wkipf8410wrj8l2qya2x5d0d0amsv-zsh-fzf-tab-unstable-2023-06-11/share/fzf-tab/modules/Src/aloxaf/fzftab.so
/nix/store/a1niyf7fv7kr473hvcw8902brajzk722-zsh-fzf-tab-unstable-2023-06-11/share/fzf-tab/modules/Src/aloxaf/fzftab.so
/nix/store/aq9znwvf973qmw7mx8dmx64xd7csx5pa-zsh-fzf-tab-unstable-2023-06-11/share/fzf-tab/modules/Src/aloxaf/fzftab.so
/nix/store/ayx5fayns349lnd3bas1d98k9045plnh-zsh-fzf-tab-unstable-2023-06-11/share/fzf-tab/modules/Src/aloxaf/fzftab.so
/nix/store/yz0cma8r5r472q3rx6qn2fml8nhk5zbf-zsh-fzf-tab-unstable-2023-06-11/share/fzf-tab/modules/Src/aloxaf/fzftab.so
```

I guess on darwin we either need to not run `install -D modules/Src/aloxaf/fzftab.so ${INSTALL_PATH}/modules/Src/aloxaf/fzftab.so`, or else we need to build and install a .dylib, if fzf-tab supports that.
