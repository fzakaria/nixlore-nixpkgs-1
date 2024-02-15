From: "ElrohirGT" <ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: where-is-my-sddm theme doesn't display background image
Date: Thu, 15 Feb 2024 15:32:50 +0000
Message-ID: <289060.c1946334477@nixpkgs.nixlore.dev>
In-Reply-To: <289060@nixpkgs.nixlore.dev>
References: <289060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289060#issuecomment-1946334477
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, using full paths is not the nix way. It is better to put a background image near to your configuration and specify the path to it relative to the file in which you specify it.
> 
> ```nix
> # /etc/nixos/configuration.nix
> (where-is-my-sddm-theme.override {
>     themeConfig.General = {
>         background = ./login-background.jpg;
>         backgroundMode = "fill";
>     };
> })
> ```
> 
> The background should be located at `/etc/nixos/login-background.jpg`

Tried this config:
```nix
(where-is-my-sddm-theme.override {
    themeConfig.General = {
        background = ./login-background.jpg;
        backgroundMode = "fill";
    };
})
```

When I execute `ls /etc/nixos/`:
```console
configuration.nix
hardware-configuration.nix
login-background.jpg
```

But when I try to rebuild it fails with:
![image](https://github.com/NixOS/nixpkgs/assets/45268815/d377e04f-bd76-4e59-8f59-0d121e5651da)
