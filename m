From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx-gui: init at 0.1.1
Date: Tue, 20 Feb 2024 08:54:45 +0000
Message-ID: <289576.rc1495449058@nixpkgs.nixlore.dev>
In-Reply-To: <289576.rc1495074255@nixpkgs.nixlore.dev>
References: <289576@nixpkgs.nixlore.dev> <289576.rc1495074255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289576#discussion_r1495449058
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apx-gui/package.nix b/pkgs/by-name/ap/apx-gui/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  buildInputs = [
> +    libadwaita
> +  ];
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix PYTHONPATH : "${python3.pkgs.makePythonPath [ python3.pkgs.pygobject3 ]}"
> +      --prefix PATH : "${lib.makeBinPath [ apx gnome-console ]}"

> Why gnome-console

Good question! Basically `apx-gui` is a frontend for `apx` so opening a terminal to run `apx` is one of the key functions of the program. Ideally this would be done in a DE agnostic way (is there a DE agnostic way to open a terminal on linux?). But the program hard-codes `kgx` i.e. `gnome-console`. This could be easily replaced with `substituteInPlace` but then what would we replace it with?  I thought bringing in `gnome-console` so that the program runs without expecting the user to have the right terminal program installed was the lesser of two evils. 

The alternative would be e.g. to call a script which goes through a list of default terminals and opens up the first one it finds, or something along those lines.
