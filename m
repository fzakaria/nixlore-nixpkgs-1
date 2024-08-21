From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kvmfr: backport security patch for potential buffer overflow & build fix for linux_6_10
Date: Wed, 21 Aug 2024 19:40:52 +0000
Message-ID: <331206.c2302880456@nixpkgs.nixlore.dev>
In-Reply-To: <331206@nixpkgs.nixlore.dev>
References: <331206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331206#issuecomment-2302880456
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Waiting on this aswell

Here is my Overlay. Works great for me
```nix
  final: prev: {                                   
    linuxPackages_latest = prev.linuxPackages_latest.extend (kfinal: kprev: {                                   
      kvmfr = prev.linuxPackages_latest.kvmfr.overrideAttrs (old: {                                   
        patches = [                                   
          (prev.fetchpatch {                                   
            url = "https://github.com/gnif/LookingGlass/commit/7305ce36af211220419eeab302ff28793d515df2.patch";                                   
            hash = "sha256-97nZsIH+jKCvSIPf1XPf3i8Wbr24almFZzMOhjhLOYk=";                                   
            stripLen = 1;                                   
          })                                   
        ];                                   
      });                                   
    });                                   
                                     
    looking-glass-client = prev.looking-glass-client.overrideAttrs (old: {                                   
      patches = [                                   
        (prev.fetchpatch {                                   
          url = "https://github.com/gnif/LookingGlass/commit/20972cfd9b940fddf9e7f3d2887a271d16398979.patch";                                   
          hash = "sha256-CqB8AmOZ4YxnEsQkyu/ZEaun6ywpSh4B7PM+MFJF0qU=";                                   
          stripLen = 1;                                   
        })                                   
      ];                                   
    });
```
