From: "barab-i" <barab-i@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swayosd: New version isn't backwards compatible and doesn't work out of the box
Date: Sun, 18 Feb 2024 20:31:35 +0000
Message-ID: <280041.c1951437276@nixpkgs.nixlore.dev>
In-Reply-To: <280041@nixpkgs.nixlore.dev>
References: <280041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280041#issuecomment-1951437276
X-GitHub-Login: barab-i
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why but installing swayosd as a system package solved the error with the `swayosd-libinput-backend`.
```nix
# configuration.nix
environment.systemPackages = with pkgs; [
  ...
  swayosd
];
```
```bash
# to start
pkexec swayosd-libinput-backend
```
It doesn't look like a proper solution, but it works.

As for udev rules, the package contains udev rules in `<<pkg>>/lib/udev/` so that should work:
```nix
# configuration.nix
services.udev.packages = [ pkgs.swayosd ];
```
