From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.plasma6.excludePackages does not work
Date: Mon, 01 Apr 2024 21:29:25 +0000
Message-ID: <300788.c2030589071@nixpkgs.nixlore.dev>
In-Reply-To: <300788@nixpkgs.nixlore.dev>
References: <300788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300788#issuecomment-2030589071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> add the following to your configuration.nix:
> 
> ```nix
>   environment.plasma6.excludePackages = with pkgs; [
>     libsForQt5.konsole
>     kdePackages.konsole
>   ];
> ```

This exact snippet works for my config.

> (Yes I know I it should be `kdePackages.konsole`, but it seems the version konsole is on version `23.08.5` which matches up with `libsForQt5.konsole`, which is strange because it should be pulling the new plasma6 version)

Then that is being pulled on by some other setting in your config. Please check for any other plasma5/qt5 references.
