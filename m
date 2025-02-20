From: "denisfalqueto" <denisfalqueto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.applet-window-buttons6 can't be built
Date: Thu, 20 Feb 2025 14:59:49 +0000
Message-ID: <382742.c2671755925@nixpkgs.nixlore.dev>
In-Reply-To: <382742@nixpkgs.nixlore.dev>
References: <382742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382742#issuecomment-2671755925
X-GitHub-Login: denisfalqueto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found a pending pull request on upstream that fixes the problem: moodyhunter/applet-window-buttons6#22. And I corrected my previous overlay so that it builds correctly now. Thanks again @peterhoeg for pointing my mistake!

```
    overlays = [
      (final: prev: {
        kdePackages = prev.kdePackages // {
          applet-window-buttons6 = prev.kdePackages.applet-window-buttons6.overrideAttrs (old: {
            patches = (old.patches or []) ++ [
                (prev.fetchpatch {
                    url = "https://github.com/moodyhunter/applet-window-buttons6/commit/e27cd7559581e84b559a5da2c7bc6ea5a3f5bf15.patch";
                    hash = "sha256-1GwZh2ZR9+cB+4ggiwsNN1KT5m8tsi/AEGZK0Cx5sdw=";
                })
            ];
          });
        };
      })
    ];
```
