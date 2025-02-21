From: "denisfalqueto" <denisfalqueto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.applet-window-buttons6 can't be built
Date: Fri, 21 Feb 2025 02:44:35 +0000
Message-ID: <382742.c2673214900@nixpkgs.nixlore.dev>
In-Reply-To: <382742@nixpkgs.nixlore.dev>
References: <382742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382742#issuecomment-2673214900
X-GitHub-Login: denisfalqueto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is fine now (I can build on my system, but there is another problem with rust-analyzer and my configuration is not producing a correct generation). Please, don't keep using this after upstream has a new release.

```
  nixpkgs = {
    config.permittedInsecurePackages = [ "electron-27.3.11" ];
    overlays = [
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
            patches = (old.patches or []) ++ [
              ./patches/applet-window-buttons6/22.patch
            ];
          });
        };
      })
    ];
```
