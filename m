From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some Python 3.12 packages segfault on import PyQt5
Date: Thu, 11 Jul 2024 15:14:23 +0000
Message-ID: <326333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326333
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example of `pyqtgraph`:

```
$ nix-shell -p "python3.withPackages(ps: [ps.pyqtgraph ps.pyqt5])" -I nixpkgs=.
$ python3 
Python 3.12.4 (main, Jun  6 2024, 18:26:44) [GCC 13.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import pyqtgraph as pg
fish: Job 1, 'python3' terminated by signal SIGSEGV (Address boundary error)
```

nixpkgs 5955103284a98d5a21f4360754b16c539e799022

@doronbehar @k0ral

-----

Other example: `curvefitgui` ([backtrace reported upstream here](https://github.com/moosepy/curvefitgui/issues/2)).

----- 

Interestingly, this doesn't fail:

```
nix shell --impure \
  --expr '
    with builtins.getFlake "nixpkgs";
    with legacyPackages.${builtins.currentSystem};
    python312.withPackages(ps: [ps.pyqt5])' \
  --command python -c 'import PyQt5.QtWidgets'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326333
