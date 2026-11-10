From: "kevinboulain" <kevinboulain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.zig-mode: replace program
Date: Tue, 10 Nov 2026 21:43:20 +0000
Message-ID: <343470.c6780041820@nixpkgs.nixlore.dev>
In-Reply-To: <343470@nixpkgs.nixlore.dev>
References: <343470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343470#issuecomment-6780041820
X-GitHub-Login: kevinboulain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are cases where there is likely one true executable that the user wants to use and the executable is only used inside Emacs. 

I can agree with that, for example when the executable is a tightly coupled implementation detail of an Emacs package (but I can't think of any right now).

> Now I agree that this kind of patch is not suitable for zig-mode. PR to undo the patch is welcome. 

That's #586421

> If you see concrete issues for specific pkgs, feel free to share them. We can undo the patch if needed.

I've taken a look at `melpa-packages.nix` and I would go as far as to say that every instance of `substituteInPlace` hardcoding a path to an executable looks wrong to me :)

> With this, users do not need to "install" the binary via other means, such as environment.systemPackages = [ pkgs.foo ]

I'm sure we can agree `environment.systemPackages` is usually not a good choice for development-oriented stuff (like a compiler, but also language servers, linters, etc) and, in the case of Nix, be better left to something like `shell.nix`.

It could be that I don't get the philosophy at play here but I'm accustomed to Emacs packages being lightweight and very 'loose': they shell out to executables usually specified by name and it's usually the user's responsibility to have the environment setup accordingly. Now they don't behave the same as their upstream versions since the user's `PATH` isn't respected anymore and implicitly install 'system' packages.

There are instances of `substituteInPlace` for `curl` (`elfeed`), `sqlite` or even `age` and if anyone has them specifically setup in their environment (for example, patched to reproduce an issue or even just a simple wrapper script to set a few options) these packages now need to be worked around instead of working out of the box. In fact, I've hit a similar issue with `pass`: https://github.com/NixOS/nixpkgs/blob/f4a03c008967841f2a0b3cb7c436fc6fc31671f6/pkgs/by-name/pa/pass/package.nix#L15
If you aren't familiar, it's 'just' a shell script shelling out to GnuPG and on any other distro it would pick up `gpg` from the `PATH` but say, if I wanted to replace `gpg` (for example with `sequoia-chameleon-gnupg`, which does provide a `gpg` executable) I now need to override and rebuild the package myself... I don't know where nixpkgs draws the line but sometimes it feels like the reproducibility/robustness is pushed a bit too far, are there guidelines about this? Some packages are wrapped so the overrides do not result in a heavy rebuild but it's more efforts for the maintainers. It sounds like a 'slot' mechanism would be a solution (like Debian's alternatives and with a special case of 'this will be fulfilled at runtime').

Sorry :)
