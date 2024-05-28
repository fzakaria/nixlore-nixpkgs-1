From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: fix evaluation failure when `fonts.packages` contains path
Date: Tue, 28 May 2024 04:10:22 +0000
Message-ID: <315149.c2134311702@nixpkgs.nixlore.dev>
In-Reply-To: <315149@nixpkgs.nixlore.dev>
References: <315149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315149#issuecomment-2134311702
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still think changing the type of fonts.packages to package is a good idea. A bit stronger type leads to much simpler steam module code.

@jian-lin I think `fonts.packages` is not a good name, but its type `list path` is reasonable since these paths are mainly used as `<dir>FONT_PATH</dir>` in a configuration file of Fontconfig. Fontconfig recursively searches these paths for font files. So `fonts.packages` should be a list of paths of directories containing font files (no matter in which subdirectories). `list path` provides flexibility, so that user can easily add some non-standard font packages to their environment, for example, `ghostscript`'s fonts and TeXLive's font packages.

The current fix and the original PR <https://github.com/NixOS/nixpkgs/pull/312268#issuecomment-2133641945> both assumed that, the packages in `fonts.packages` always install fonts into `$out/share/fonts`. I think this is not a good assumption.

But, since all font packages in nixpkgs do install fonts into `$out/share/fonts`, I think it is OK to merge this as a fix.

A more correct method might be:
1. Change the type of `programs.steam.fontPackages` to `listOf path`, aligning to `fonts.packages`.
2. `let` a new package `steamFonts`, which aggregates all paths in `fontPackages` and installs to `$out/share/fonts` (like `x11Fonts` in <https://github.com/nixos/nixpkgs/blob/master/nixos/modules/config/fonts/fontdir.nix#L9-L21>).
4. `programs.steam.extraPackages = [ steamFonts ];`
5. (optional) Rename `fonts.packages` to some other name like `fonts.directories`, and rename `programs.steam.fontPackages` to `programs.steam.fontDirectories` in a separate PR.
6. (further) find a way to let Steam respect system Fontconfig configurations.
