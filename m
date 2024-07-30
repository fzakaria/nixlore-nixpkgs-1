From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama systemd service hardening is too agressive
Date: Tue, 30 Jul 2024 12:22:07 +0000
Message-ID: <331069.c2258221296@nixpkgs.nixlore.dev>
In-Reply-To: <331069@nixpkgs.nixlore.dev>
References: <331069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331069#issuecomment-2258221296
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just upgraded to the unstable module and package and things are still looking fine. The only nvidia related config I have is

```nix
  nixpkgs.config.cudaSupport = true;

  hardware.opengl = {
    enable = true;
  };

  services.xserver.videoDrivers = [
    "nvidia"
  ];

  environment.systemPackages = with pkgs; [
    cudatoolkit # why? not sure
    nvtopPackages.nvidia
  ];
```
