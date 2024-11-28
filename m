From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpclient refers to /usr/bin/gpservice
Date: Thu, 28 Nov 2024 22:18:49 +0000
Message-ID: <350111.c2506808945@nixpkgs.nixlore.dev>
In-Reply-To: <350111@nixpkgs.nixlore.dev>
References: <350111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350111#issuecomment-2506808945
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release notes are lacking IMHO. They say what has changed and why, but not what nixos users must change.

Anyway delete this:
```nix
services.globalprotect = {enable = true;};
```
Add this:
```nix
environment.systemPackages = with pkgs; [
    gpauth
    gpclient
  ];
```
I am still not clear if I need both, but I think I do.

Then start the VPN with a command like:
```sh
sudo  gpclient --fix-openssl  connect  <endpoint>
```
At least this is sufficient for my needs :-)

I notice that there still is a [services.globalprotect](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/services/networking/globalprotect-vpn.nix) settings, but I think this relies on the gpservice binary that doesn't exist anymore(???), so maybe the nixos module should get dropped entirely?
