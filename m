From: "chakibchemso" <chakibchemso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iconpack-obsidian: update fails with broken symlink lock.svg
Date: Fri, 12 Sep 2025 11:00:03 +0000
Message-ID: <394218.c3284816006@nixpkgs.nixlore.dev>
In-Reply-To: <394218@nixpkgs.nixlore.dev>
References: <394218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394218#issuecomment-3284816006
X-GitHub-Login: chakibchemso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- found a better fix, instead of removing it. correct it! apparently the link was pointing to the wrong path...
```nix
    package = pkgs.iconpack-obsidian.overrideAttrs (old: {
      # This command runs after the build and before the final checks.
      postFixup = ''
        rm -f $out/share/icons/Obsidian/actions/96/lock.svg
        ln -sf $out/share/icons/Obsidian/actions/scalable/system-lock-screen.svg $out/share/icons/Obsidian/actions/96/lock.svg
        echo "Fixed iconpack-obsidian by correcting the broken symlink."
      '';
    });
```
