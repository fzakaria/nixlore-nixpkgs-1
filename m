From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Sun, 04 Feb 2024 02:28:32 +0000
Message-ID: <285233.rc1477164578@nixpkgs.nixlore.dev>
In-Reply-To: <285233.patch.cee13123c01a@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev> <285233.patch.cee13123c01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#discussion_r1477164578
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -15,73 +16,233 @@ let
> [...]
> +        "rundll32.exe"
> +        "wslpath"
> +      ];
> +      keep = {
> +        "$browser" = true;
> +        "$KDE_SESSION_VERSION" = true;
> +        "$printf" = true;
> +      };

Upstream's source uses this `$printf` variable to invoke `/usr/bin/printf` if it's available, and otherwise use the shell builtin. Since we're controlling the interpreter, I think we can just rewrite this to plain `printf` and let resholve pick up the builtin.

```suggestion
      fix."$printf" = [ "printf" ];
      keep = {
        "$browser" = true;
        "$KDE_SESSION_VERSION" = true;
      };
```

For posterity: what they're doing here strikes me as strange and the commit that introduced it doesn't explain. I'm just projecting--but the only sense I can make of it is that they got bit by some printf differences when users try running this with different shells, and figured they'd mitigate that by specifying a system path? Maybe they're imaging it would usually be a GNU printf and thus ~stable across shells? (But of course on macOS it'll be the BSD printf. Maybe BSD and GNU printf are more-compatible than different shell builtins?)
