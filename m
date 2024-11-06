From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg crashes at startup, starting graphical session impossible
Date: Wed, 06 Nov 2024 16:33:23 +0000
Message-ID: <352328.c2460253569@nixpkgs.nixlore.dev>
In-Reply-To: <352328@nixpkgs.nixlore.dev>
References: <352328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352328#issuecomment-2460253569
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please `nixos-rebuild boot` and then reboot.

I did that

> Are you mixing nixpkgs revisions?

I'm pinning nixpgks the oldschool way:

```nix
pkgs.mkShell {
  nixkpkgsUrl = "https://github.com/NixOS/nixpkgs/archive/27e30d177e57d912d614c88c622dcfdb2e6e6515.tar.gz";
  shellHook = ''
    rebuild () {
      echo Copying config from ~/.cfg
      sudo cp -rf ${config} ${extensions} /etc/nixos
      sudo nixos-rebuild -I "nixpkgs=${nixkpkgsUrl}" $@
    }
  '';
}
```
