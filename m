From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimix-cursors: cursors are all empty files (or links to empty files)
Date: Fri, 23 May 2025 04:10:24 +0000
Message-ID: <404459.c2903186544@nixpkgs.nixlore.dev>
In-Reply-To: <404459@nixpkgs.nixlore.dev>
References: <404459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404459#issuecomment-2903186544
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

snip from the build log:
```
vimix-cursors> generating ./cell.png 64
vimix-cursors> ./cell.svg: line 1: cairosvg: command not found
vimix-cursors> generating ./bottom_side.png 64
vimix-cursors> ./bottom_side.svg: line 1: cairosvg: command not found
vimix-cursors> generating ./bottom_right_corner.png 64
vimix-cursors> ./bottom_right_corner.svg: line 1: cairosvg: command not found
vimix-cursors> generating ./bottom_left_corner.png 64
vimix-cursors> ./bottom_left_corner.svg: line 1: cairosvg: command not found
vimix-cursors> generating ./all-scroll.png 64
vimix-cursors> ./all-scroll.svg: line 1: cairosvg: command not found
vimix-cursors> generating ./alias.png 64
vimix-cursors> ./alias.svg: line 1: cairosvg: command not found
vimix-cursors> xcursorgen: PNG error while reading x1/alias.png
vimix-cursors> xcursorgen: PNG error while reading x1/all-scroll.png
vimix-cursors> xcursorgen: PNG error while reading x1/bottom_left_corner.png
vimix-cursors> xcursorgen: PNG error while reading x1/bottom_right_corner.png
vimix-cursors> xcursorgen: PNG error while reading x1/bottom_side.png
vimix-cursors> xcursorgen: PNG error while reading x1/cell.png
```

My `nix-locate` cache was showing `python311Packages.cairosvg.out` as containing `bin/cairosvg` but if I build the package right now, it does not.

After updating my nix-locate cache, no package appears to have `bin/cairosvg`.
