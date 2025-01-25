From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-astronaut: not working even with config
Date: Sat, 25 Jan 2025 23:03:31 +0000
Message-ID: <374821.c2614128398@nixpkgs.nixlore.dev>
In-Reply-To: <374821@nixpkgs.nixlore.dev>
References: <374821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374821#issuecomment-2614128398
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue in my previous comment can be solved if explicitely declare qt packages in `extraPackages`:
```
    services.displayManager.sddm = {
      package = pkgs.kdePackages.sddm;
      enable = true;
      theme = "sddm-astronaut-theme";
      wayland.enable = true;
      extraPackages = with pkgs; [
        kdePackages.qtsvg
        kdePackages.qtmultimedia
        kdePackages.qtvirtualkeyboard
      ];
    };
```
so my question is: the dependencies reported in `sddm-astronaut` package will be always useless and uneffective?
