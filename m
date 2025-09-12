From: "chakibchemso" <chakibchemso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iconpack-obsidian: update fails with broken symlink lock.svg
Date: Fri, 12 Sep 2025 10:39:56 +0000
Message-ID: <394218.c3284761366@nixpkgs.nixlore.dev>
In-Reply-To: <394218@nixpkgs.nixlore.dev>
References: <394218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394218#issuecomment-3284761366
X-GitHub-Login: chakibchemso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- It seems like the problem is upstream. and must be (ideally) fixed there:
- The [lock.svg](https://github.com/madmaxms/iconpack-obsidian/blob/master/Obsidian/actions/96/lock.svg) is a symlink to [system-lock-screen.svg](https://github.com/madmaxms/iconpack-obsidian/blob/master/Obsidian/actions/96/system-lock-screen.svg) which is missing.

- For now a quick fix is to remove it through an overlay, for anyone wondering:

use:
```nix
    package = pkgs.iconpack-obsidian.overrideAttrs (old: {
      # This command runs after the build and before the final checks.
      postFixup = ''
        rm -f $out/share/icons/Obsidian/actions/96/lock.svg
        echo "Fixed iconpack-obsidian by removing broken symlink."
      '';
    });
```
instead of:
```nix
    package = pkgs.iconpack-obsidian;
```
