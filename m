From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit_gnome: move to pkgs/by-name, use finalAttrs
Date: Mon, 27 May 2024 17:23:33 +0000
Message-ID: <315057.c2133858531@nixpkgs.nixlore.dev>
In-Reply-To: <315057@nixpkgs.nixlore.dev>
References: <315057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315057#issuecomment-2133858531
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`getExe` is simply designed for executables in `$out/bin` or `$bin/bin`:

https://github.com/NixOS/nixpkgs/blob/7acc08c9833e876447675f2a89e1a154e22fa6bc/lib/meta.nix#L185-L192

Therefore, the same goes for `meta.mainProgram`:

https://github.com/NixOS/nixpkgs/blob/51cd84ba57e5acde737d71919b1728fb309b1296/pkgs/README.md?plain=1#L385-L391

These apply to executables that are meant to be run directly from a terminal, e.g. via `nix run`. I still disagree with restructuring the package just to shoehorn it into a format for using `getExe`, as this executable is not meant to be run in this way; the executable is designed to operate within a specific desktop environment (GNOME), and is simply an internal implementation detail. Rolling-your-own-DE (as in the case of using a WM) isn't the main usecase for this executable, so exposing it in `$out/bin` doesn't make sense IMO.
