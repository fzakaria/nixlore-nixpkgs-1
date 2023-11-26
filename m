From: "farra" <farra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: `withPackages` doesn't work with Doom Emacs
Date: Sun, 26 Nov 2023 23:18:47 +0000
Message-ID: <267548.c1826934609@nixpkgs.nixlore.dev>
In-Reply-To: <267548@nixpkgs.nixlore.dev>
References: <267548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267548#issuecomment-1826934609
X-GitHub-Login: farra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit the exact same issue. Below is simple confirmation and some steps for reproducing.

**Context**
Relatively new to nix and home-manager. Attempting to setup a new machine / environment using home-manager. Intention was to setup emacs29 + doom emacs.  Approach was to install emacs29 via nix/home-manager, then install doom emacs manually. Rational is based on the sense that [nix-doom-emacs](https://github.com/nix-community/nix-doom-emacs) was not necessarily stable and based on [this 2 year old reddit thread](https://www.reddit.com/r/NixOS/comments/qyl4su/best_way_to_install_doom_emacs_using_home_manager/).

**Reproducing**

Using a new home-manager installation, configure ``home.nix`` like this:

https://www.reddit.com/r/emacs/comments/15opqdy/installing_emacs_on_macos_with_nix_or_homebrew/

Specifically, when using the following in ```home.nix```

````
let
  emacs-overlay = import (fetchTarball {
    url = "https://github.com/nix-community/emacs-overlay/archive/master.tar.gz";
    sha256 = "1jppksrfvbk5ypiqdz4cddxdl8z6zyzdb2srq8fcffr327ld5jj2";
  });
  my-emacs = pkgs.emacs29.override {
    withNativeCompilation = true;
    withSQLite3 = true;
    withTreeSitter = true;
    withWebP = true;
  };
  my-emacs-with-packages = (pkgs.emacsPackagesFor my-emacs).emacsWithPackages (epkgs: with epkgs; [
    pkgs.mu
    vterm
    multi-vterm
    pdf-tools
    treesit-grammars.with-all-grammars
  ]);
in
{
  programs.emacs = {
    enable = true;
    package = my-emacs-with-packages;
  };
````

Then attempt to run:

````
git clone --depth 1 https://github.com/doomemacs/doomemacs ~/.config/emacs
~/.config/emacs/bin/doom install
````

You will get the error that @azahi posted.

However, if I changed the above block to:

````
let
  emacs-overlay = import (fetchTarball {
    url = "https://github.com/nix-community/emacs-overlay/archive/master.tar.gz";
    sha256 = "1jppksrfvbk5ypiqdz4cddxdl8z6zyzdb2srq8fcffr327ld5jj2";
  });
  my-emacs = pkgs.emacs29.override {
    withNativeCompilation = true;
    withSQLite3 = true;
    withTreeSitter = true;
    withWebP = true;
  };
  my-emacs-with-packages = (pkgs.emacsPackagesFor my-emacs).emacsWithPackages (epkgs: with epkgs; [
    pkgs.mu
    vterm
    multi-vterm
    pdf-tools
    treesit-grammars.with-all-grammars
  ]);
in
{
  programs.emacs = {
    enable = true;
    package = my-emacs;
  };
````

Note I'm now using ``package = my-emacs``, not ``package = my-emacs-with-packages``

With that change, then doom emacs installs correctly.

**Comment**
There aren't many great resources online for this yet. AFAIK, there hasn't yet emerged a set of best practices for using home-manager and doom emacs.  This is my second attempt at using home-manager. The first was 2 years ago and I abandoned it shortly thereafter. It appears home-manager is more polished and stable now, but these sort of errors would certainly discourage adoption of what are fairly common configurations.
