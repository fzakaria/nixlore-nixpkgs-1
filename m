From: "sirn" <sirn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-color-emoji: TTF file is broken / incompatible with some apps
Date: Sun, 08 Jun 2025 10:21:59 +0000
Message-ID: <396793.c2953878498@nixpkgs.nixlore.dev>
In-Reply-To: <396793@nixpkgs.nixlore.dev>
References: <396793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396793#issuecomment-2953878498
X-GitHub-Login: sirn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got the same issue, and decided to dig a bit further.

It looks like the one on Google Fonts is embedding emojis via COLR/CPAL tables with embedded SVG, while the one built by Nix is using CBDT/CBLC (e.g. embedded PNGs).

You can try using `ttx` from `python3Packages.fonttools` to extract the font data:

```
ttx -z extfile NotoColorEmoji-Regular.ttf
```

Nix version of Noto Color Emoji should have a bitmaps/ directory containing all the emoji glyphs as PNG files, while Google Fonts one should have embedded SVG in the resulting ttx file (in addition to other tables).

Given that Nix version of Noto Color Emoji started working after enabling `useEmbeddedBitmaps`, I started looking if there were recent changes in fontconfig that might break this. There is this issue: [Noto Color Emoji is broken with fontconfig 2.15.0](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/issues/409), but this is not relevant in this case, since Nix never backported the `outline`/`scalable` changes that broke Noto Color Emoji in 2.15.0. It's worth noting here that by default, fontconfig didn't have `embeddedbitmap` disabled.

In fontconfig, `embeddedbitmap` (`FC_EMBEDDED_BITMAP`) is only being used as a hint for a renderer to decide whether to load the embedded bitmap or not and does not prevent the font from being matched by fontconfig. Technically, fonts with CBDT/CBLC _are_ fonts with embedded bitmap, so it's possible that the fact that it was working previously was actually a bug somewhere in the font rendering stack...

Firefox and Cairo pass `FT_LOAD_NO_BITMAP` to FreeType when `embeddedbitmap` is set to `false`. However, given freetype was last bumped to 2.13.3 in August 2024, I can't see any reason why this is happening now. From a quick glance at changelogs, I can't find any changes between 2.13.2 to 2.13.3 that might have caused this either. (This is where I'm stuck.) 

I'm kinda wondering if the better way to fix this might be to turn on `embeddedbitmap` by default (given that upstream fontconfig didn't have it disabled), and selectively disable `embeddedbitmap` for a known problematic font instead (e.g. Calibri).
