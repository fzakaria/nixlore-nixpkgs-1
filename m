From: "leoperegrino" <leoperegrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Fri, 13 Sep 2024 15:11:29 +0000
Message-ID: <322400.c2349187861@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2349187861
X-GitHub-Login: leoperegrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ereslibre Hi, sorry for bumping again this thread but now I've got some insights related to our previous discussion. I managed to run in stable using the previously corrected `deploy`:

> ```yaml
>    deploy:
>       resources:
>         reservations:
>           devices:
>            - driver: cdi
>              device_ids:
>                 - nvidia.com/gpu=all
> ```

I was not being able to run this way in stable before because `hardware.graphics` option does not exist right now. I found out that the option was renamed in [this commit](https://github.com/NixOS/nixpkgs/commit/98cef4c27326d0f9e521654441929c1c7c64f8e9) from `hardware.opengl`, which we didn't mention in our debugging. 

I noticed that without that option my `/var/run/cdi/nvidia-container-toolkit.json` was empty despite enabling `hardware.nvidia-container-toolkit`, which caused errors such as `CDI device injection failed: unresolvable CDI devices nvidia.com/gpu=all`.

In summary, in nixos stable (`24.05.20240817.c42fcfb`), I'm running these options:

```nix
  hardware = {
    opengl.enable = true;
    nvidia-container-toolkit.enable = true;
    nvidia = {
       ...
    };
  };

  services = {
    xserver = {
      enable = false;
      videoDrivers = [ "nvidia" ];
    };
  };

```

I hope that this discussion was helpful for you as it was for me, since you said that you are the one documenting this. Might be important to have in mind the different options for different branches.

Thanks!
