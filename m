From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix electron wrappers to use makeShellWrapper
Date: Tue, 04 Jun 2024 17:51:44 +0000
Message-ID: <316961.c2148092014@nixpkgs.nixlore.dev>
In-Reply-To: <316961@nixpkgs.nixlore.dev>
References: <316961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316961#issuecomment-2148092014
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least for on-GH, the only motivation I could find was @nyabinary's comment from here: https://github.com/NixOS/nixpkgs/pull/284669#issuecomment-1914976072

Unfortunately, `makeBinaryWrapper` does not have the ability to do [variable expansion at runtime](https://github.com/NixOS/nixpkgs/issues/172583#issue-1232967737) which is exactly what is needed here for `NIXOS_OZONE_WL`. `koodo-reader` is another electron app that states the same reasoning for using `makeShellWrapper`:
https://github.com/NixOS/nixpkgs/blob/6bbe67d5ee08bc092493de2d522d1a7bc7f389cb/pkgs/by-name/ko/koodo-reader/package.nix#L82-L89

And to note, `makeWrapper` is currently pointing to `makeShellWrapper`, but I chose to be explicit here and write `makeShellWrapper` so that this change doesn't accidentally get refactored out later.
I've updated the comment as well.
