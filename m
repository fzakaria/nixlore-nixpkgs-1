From: "meteokr" <meteokr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: VirtualGL has no working examples
Date: Sun, 13 Oct 2024 01:30:38 +0000
Message-ID: <340636.c2408776325@nixpkgs.nixlore.dev>
In-Reply-To: <340636@nixpkgs.nixlore.dev>
References: <340636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340636#issuecomment-2408776325
X-GitHub-Login: meteokr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to get this working, and I've done a write up on how here: https://discourse.nixos.org/t/looking-for-help-setting-up-virtualgl-with-turbovnc/51875/3

Basically the needed config is this: 
```
    environment.systemPackages = with pkgs; [
      turbovnc
      virtualgl
      pkgsi686Linux.virtualgl
    ];

    environment.sessionVariables = {
      LD_LIBRARY_PATH="/run/opengl-driver/lib/:/run/opengl-driver-32/lib:${pkgs.virtualglLib}/lib:${pkgs.pkgsi686Linux.virtualglLib}/lib";
    };

    boot.extraModprobeConfig = ''
      options amdgpu virtual_display=0000:01:00.0,1
    '';

    services.displayManager.autoLogin = {
      enable = true;
      user = "testuser";
    };

    hardware.opengl.enable = true;
    hardware.opengl.driSupport32Bit = true;

    networking.firewall.allowedTCPPorts = [ 5901 ];
```

If this could be updated on the official wiki I would appreciate it to help anyone else trying to achieve this.

EDIT: Sorry for accidentally closing this, then reopening it. Hopefully that didn't ruffle anything. I meant to just update this issue with my results.
