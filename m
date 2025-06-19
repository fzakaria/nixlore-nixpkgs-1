From: "ushitora-anqou" <ushitora-anqou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: 20250509 -> 20250613
Date: Thu, 19 Jun 2025 13:20:26 +0000
Message-ID: <416468.c2988083114@nixpkgs.nixlore.dev>
In-Reply-To: <416468@nixpkgs.nixlore.dev>
References: <416468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416468#issuecomment-2988083114
X-GitHub-Login: ushitora-anqou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks for me too on 7950X3D + RTX 4070 Ti Super. It fixed after reverting to 20250509.

Edit: After some struggle I ended up the following setting:

```nix
  nixpkgs.config = {
    packageOverrides = pkgs: {
      linux-firmware = pkgs.linux-firmware.overrideAttrs rec {
        version = "20250509";
        src = pkgs.fetchzip {
          url = "https://cdn.kernel.org/pub/linux/kernel/firmware/linux-firmware-${version}.tar.xz ";
          hash = "sha256-0FrhgJQyCeRCa3s0vu8UOoN0ZgVCahTQsSH0o6G6hhY=";
        };
      };
    };
  };
```
