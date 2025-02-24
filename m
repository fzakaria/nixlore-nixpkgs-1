From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: crash when displaying Unicode characters
Date: Mon, 24 Feb 2025 11:16:39 +0000
Message-ID: <384729.c2678113283@nixpkgs.nixlore.dev>
In-Reply-To: <384729@nixpkgs.nixlore.dev>
References: <384729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384729#issuecomment-2678113283
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Workaround

It seems the issue is fallback-ing to system fonts. If you set the fallback fonts correctly in your Wezterm configuration it seems that this avoid the issue, e.g.:

```lua
-- ~/.config/wezterm/wezterm.lua
config.font = wezterm.font_with_fallback {
  -- Main font
  "Hack Nerd Font",
  -- Fallback fonts for Asian characters
  "Noto Sans CJK HK",
  "Noto Sans CJK JP",
  "Noto Sans CJK KR",
  "Noto Sans CJK SC",
  "Noto Sans CJK TC",
  -- This is probably not needed, but it doesn't hurt either
  "Noto Sans",
}
```

Of course you have to have the fonts installed someway, e.g.: via Home-Manager:

```nix
{ pkgs, ... }:
{
  home.packages = with pkgs; [ noto-fonts noto-fonts-cjk-sans ];
}
```

To get the name of fonts, the following command is a good first step:

```console
$ wezterm ls-fonts --list-system
```

But keep in mind that if any fonts has e.g.: Asian characters in name, you may trigger the bug, so you may need to run this command in a non-Wezterm terminal.
