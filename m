From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] js8call: 2.2.0 -> 2.3.1
Date: Sat, 27 Dec 2025 07:31:18 +0000
Message-ID: <422981.c3693792967@nixpkgs.nixlore.dev>
In-Reply-To: <422981@nixpkgs.nixlore.dev>
References: <422981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422981#issuecomment-3693792967
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, thanks for helping maintain this package. I have been unable to get the nixos-25.11 build of js8call 2.3.1 to work. Everything about it seems great - it controls my G90, receives audio, and decodes - BUT there's no audio output at all, ever. I've tried various audio devices (USB and default built-in audio) and running both on a NixOS 25.11 laptop with KDE and WSL2 Linux on a completely different computer. Clicking "Tune" or "CQ" never produces any audio, no matter what I try.

I tried on the v2.2.0 from nixos-25.05 and clicking "Tune" produces a loud tone every time, when set to any device.

Here is the specific shell.nix I'm using for testing:

```nix
let
  nixpkgs = fetchTarball {
    name = "nixpkgs";

    # nixos-25.04 from 2025-12-26
    # js8call v2.2.0
    url = "https://github.com/NixOS/nixpkgs/archive/fd0ca39.tar.gz";
    sha256 = "0jm040pl8p40nld00z55l6zxwnzaigx8xxkp559d24pzl3n0vs0d";

    # NOT working nixos-25.11 from 2025-11-30:
    # js8call v2.3.1
    #url = "https://github.com/NixOS/nixpkgs/archive/d542db7.tar.gz";
    #sha256 = "0x6wjmpzxrrlmwwq8v3znpyr1qs5m1vf9bdgwwlq0lr5fl8l4v67";
  };
  pkgs = import nixpkgs {};
in
  pkgs.mkShell {
    packages = [ pkgs.js8call ];
  }
```

I'm not sure whether it's relevant, but the 2.3.1 version prints these errors immediately on startup:

```
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
```

Please let me know if there's anything I can try to fix it or to improve the package! It would be great to get 2.3.1 working, especially since 2.2.0 does not support my radio :)

EDIT: It works on the precise version of this PR, https://github.com/NixOS/nixpkgs/pull/422981/commits/4693d31ff12c423e66f52eb10073e2eee6056600. So I can go with that for now, but it would be good to get nixos-25.11 fixed.
