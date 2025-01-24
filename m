From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_13.cpupower
Date: Fri, 24 Jan 2025 16:34:24 +0000
Message-ID: <375865.c2612938751@nixpkgs.nixlore.dev>
In-Reply-To: <375865@nixpkgs.nixlore.dev>
References: <375865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375865#issuecomment-2612938751
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn’t test it further yet, but this package at least fix made it build successfully:

```nix
    boot.kernelPackages = pkgs.linuxPackages_latest.extend (lpFinal: lpPrev: {
      cpupower = lpPrev.cpupower.overrideAttrs (old: {
        nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ pkgs.which ];
        makeFlags = (old.makeFlags or []) ++ [ "INSTALL_NO_TRANSLATIONS=1" ];
      });
    });
```
