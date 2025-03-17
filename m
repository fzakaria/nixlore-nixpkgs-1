From: "damiankorcz" <damiankorcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Mon, 17 Mar 2025 22:00:32 +0000
Message-ID: <374771.c2731030868@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2731030868
X-GitHub-Login: damiankorcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @cything,

I've overlaid this LACT and hwdata update like so in my `flake.nix`:

In inputs:
```nix
lact-pr.url = "github:cything/nixpkgs?ref=lact";
```

In modules:
```nix
{
    nixpkgs.overlays = [
        (final: prev: {
            lact = final.callPackage "${lact-pr}/pkgs/by-name/la/lact/package.nix" {
                hwdata = final.callPackage "${lact-pr}/pkgs/by-name/hw/hwdata/package.nix" { };
            };
        })
    ];
}
```

This is more a sanity check since I'm not too familiar with overlays. Let me know if that is the expected way to do tests like this.

---
A few issues:

1. LACT complains about a missing daemon on launch, I resolve this by adding the following to my config:
```nix
systemd.services.lact = {
    description = "LACT Daemon";
    after = [ "multi-user.target" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
        ExecStart = "${pkgs.lact}/bin/lact daemon";
    };
    enable = true;
};
```

Would be nice to have this integrated into the package.

2. Overclocking isn't enabled by default and trying to use the option in the UI gives the following prompt:

![Screenshot_20250317_201748](https://github.com/user-attachments/assets/f5611785-e438-4d00-be46-5ec1819d808f)

Clicking OK and restarting the system, predictably, doesn't change anything.

The solution for me was to set:

```nix
boot.kernelParams = [ "amdgpu.ppfeaturemask=0xfffd7fff" ];
```

I got this from the [NixOS options available for CoreCtrl](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=programs.corectrl). Specifically the `gpuOverclock` ones. We might want to have the same set of options for LACT for convenience.

---

Pretty sure the following issues are something else and not packaging on our end, but regardless:

1. The Information tab does show the correct GPU Model and Card Manufacturer, however it doesn't recognise the Card Model. I specifically have the [Sapphire RX 9070 XT Pulse](https://www.sapphiretech.com/en/consumer/pulse-radeon-rx-9070-xt-16g-gddr6).
![image](https://github.com/user-attachments/assets/0b10b0a4-1f10-4240-ab06-978b9e9772a6)

2. The static Fan control option doesn't work. Switching to it also breaks the other options:
![image](https://github.com/user-attachments/assets/a6d9a9a7-735a-4cba-9265-c2a9f70470cd)

Overall, seems that the Overclocking and Fan control features that are supposed to work are working now. 

Thanks to all for getting this update!
