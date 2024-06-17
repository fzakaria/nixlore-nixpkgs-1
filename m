From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nautilus: Add NixOS module and pass extensions thru wrapper
Date: Mon, 17 Jun 2024 20:44:18 +0000
Message-ID: <319535.c2174390037@nixpkgs.nixlore.dev>
In-Reply-To: <319535@nixpkgs.nixlore.dev>
References: <319535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319535#issuecomment-2174390037
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I think I finally fully understood your intentions in your last 2 comments[1,2], so I'll reply to both of them here, as my reply is general about this PR and not specific to the details commented upon in the linked review threads.

So basically it seems to me we have a general issue about some functionality in Nixpkgs not available when decoupled from the NixOS modules system - one example is the [mentioned `gsettings` issue](https://github.com/NixOS/nixpkgs/issues/33277) and also the environment variable `NAUTILUS_4_EXTENSION_DIR` which is currently loaded with files only by the NixOS module option `services.gnome.core-utilities.enable`.

Indeed this is a bit annoying, and it would have been wonderful if one could launch nautilus even on a plasma desktop with:
```sh
nix run --impure \
  --expr 'with (builtins.getFlake "nixpkgs").legacyPackages.${builtins.currentSystem};
    nautilus.withExtensions [
      nautilus-python
      kdeconnect
      wezterm
      nautilus-open-any-terminal
    ]
  '
```
However I'm not sure we'll ever be able to reach such a utopia in the near future. I also doubt whether the developers of Gnome and nautilus will ever support such usage on an FHS-compliant system without Gnome fully and properly installed.

Due to that, I strongly believe it won't be bad at all if all of the nautilus extensions system will only be supported by the `gnome` or `programs.nautilus` NixOS module - hence I don't see any value in the effort to create a `nautilus-with-extensions` derivation.

Not only that, this PR isn't worth anything IMO if the extensions' gsettings are not handled by the `programs.nautilus.extensions` module or whatever module you may edit in this PR, as this is the most non trivial thing I wanted to document in https://github.com/NixOS/nixpkgs/pull/240780 .

Your knowledge @jtojnar on the inner details of the gnome ecosystem is impressive and deeply valuable to Nixpkgs, but it is frustrating how your aspiration to reach a perfect interface with it, that will cover all possible use-cases, eventually smears out more modest contributions such as documentation efforts like https://github.com/NixOS/nixpkgs/pull/240780 , and hence blocks other users from at least getting to know too, just a little bit the inner details of the `services.gnome` module options.

------

1. https://github.com/NixOS/nixpkgs/pull/319535#discussion_r1639804595
2. https://github.com/NixOS/nixpkgs/pull/319535#discussion_r1639468000
