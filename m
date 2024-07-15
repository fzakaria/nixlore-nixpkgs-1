From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arma3-unix-launcher: init at 413
Date: Mon, 15 Jul 2024 20:23:30 +0000
Message-ID: <324452.c2229335289@nixpkgs.nixlore.dev>
In-Reply-To: <324452@nixpkgs.nixlore.dev>
References: <324452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324452#issuecomment-2229335289
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That works fine. Is `qt5.callPackage` what packages in `pkgs/by-name/` are called by, though?
>
> Honestly, I really don't know how it works or if there's something special with Qt5 apps and packaging.

Packages in `by-name` are always called with the top-level `callPackage`; the `libsForQt5.callPackage` is (IMO) fairly useless, as all it does is add the corresponding `libsForQt5.wrapQtAppsHook` (which we can just do ourselves instead).

> Weird, shouldn't be doing that. Try building it with `nix-build -E 'with import <nixpkgs> {}; qt5.callPackage ./package.nix { buildDayZLauncher = true; }'`

Normally to do a proper test of a package in nixpkgs, we'd use `nix-build -A attrname` (or if you want to override it, something like `nix-build -E '(import ./. {}).attrname.override { foo = "bar"; }`)
