From: "MatheoVignaud" <MatheoVignaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-astronaut: module QtMultimedia is not installed
Date: Sun, 13 Jul 2025 13:52:34 +0000
Message-ID: <390251.c3067061394@nixpkgs.nixlore.dev>
In-Reply-To: <390251@nixpkgs.nixlore.dev>
References: <390251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390251#issuecomment-3067061394
X-GitHub-Login: MatheoVignaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem, but adding `kdePackages.qtmultimedia` didn't change anything. Here is my sddm config:
 ```  
  services.displayManager.sddm = {
    enable = true;
    package = pkgs.kdePackages.sddm;

    theme = "sddm-astronaut-theme";
    extraPackages = [
       pkgs.sddm-astronaut
       pkgs.kdePackages.qtbase
       pkgs.kdePackages.qtwayland
       pkgs.kdePackages.qtmultimedia
       ];
    settings = {
      Theme = {
        Current = "sddm-astronaut-theme";
      };
    };

    wayland.enable = true;
  };
```

I have hyprland in desktop environment
