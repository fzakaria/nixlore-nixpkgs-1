From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: new Nvidia beta driver 550.40.07
Date: Wed, 31 Jan 2024 07:07:11 +0000
Message-ID: <285112.c1918510709@nixpkgs.nixlore.dev>
In-Reply-To: <285112@nixpkgs.nixlore.dev>
References: <285112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285112#issuecomment-1918510709
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case you're probably on one of the stable branches then. Try this

```
    hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta.overrideAttrs {
      version = "550.40.07";
      # the new driver
      src = fetchurl
          {
            url = "https://download.nvidia.com/XFree86/Linux-x86_64/550.40.07/NVIDIA-Linux-x86_64-550.40.07.run";
            sha256 = "sha256-KYk2xye37v7ZW7h+uNJM/u8fNf7KyGTZjiaU03dJpK0=";
          };
    };
```
