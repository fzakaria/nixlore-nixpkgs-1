From: "lz37" <lz37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.applet-window-buttons6 can't be built
Date: Fri, 21 Feb 2025 06:13:05 +0000
Message-ID: <382742.c2673566325@nixpkgs.nixlore.dev>
In-Reply-To: <382742@nixpkgs.nixlore.dev>
References: <382742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382742#issuecomment-2673566325
X-GitHub-Login: lz37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@denisfalqueto Thank you! i mixed your code and it words well!

```nix
nixpkgs = {
  config = pkgs-config;
  overlays = pkgs-overlays ++ [
    (final: prev: {
      kdePackages = prev.kdePackages // {
        applet-window-buttons6 = prev.kdePackages.applet-window-buttons6.overrideAttrs (old: {
          version = "0.13.0-master";
          src = prev.fetchFromGitHub {
            owner = "moodyhunter";
            repo = "applet-window-buttons6";
            rev = "master";
            hash = "sha256-POr56g3zqs10tmCbKN+QcF6P6OL84tQNkA+Jtk1LUfY=";
          };
          patches = (old.patches or [ ]) ++ [
            (prev.fetchpatch {
              url = "https://github.com/moodyhunter/applet-window-buttons6/commit/e27cd7559581e84b559a5da2c7bc6ea5a3f5bf15.patch";
              hash = "sha256-1GwZh2ZR9+cB+4ggiwsNN1KT5m8tsi/AEGZK0Cx5sdw=";
            })
          ];
        });
      };
    })
  ];
};
```
