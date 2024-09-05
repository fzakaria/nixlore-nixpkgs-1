From: "chmanie" <chmanie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia container toolkit does not work on Docker but works in Podman
Date: Thu, 05 Sep 2024 11:31:21 +0000
Message-ID: <337873.c2331285440@nixpkgs.nixlore.dev>
In-Reply-To: <337873@nixpkgs.nixlore.dev>
References: <337873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337873#issuecomment-2331285440
X-GitHub-Login: chmanie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry for hijacking this, but it might be related.

For me the command line outlined above **does work with podman** but **not** with docker. There I am getting

```
docker: Error response from daemon: could not select device driver "cdi" with capabilities: [].
```

My config is as follows:

```nix
  hardware = {
    nvidia = {
      package = config.boot.kernelPackages.nvidiaPackages.stable;

      modesetting.enable = true;

      powerManagement.enable = true;
      powerManagement.finegrained = true;

      open = false;

      nvidiaSettings = true;

      prime = {
        offload = {
          enable = true;
          enableOffloadCmd = true;
        };
        amdgpuBusId = "PCI:10:00:0";
        nvidiaBusId = "PCI:1:00:0";
      };
    };
    nvidia-container-toolkit = {
      enable = true;
    };
  };
```
