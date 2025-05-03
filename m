From: "m-kuzmin" <m-kuzmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuration options for systemd-homed
Date: Sat, 03 May 2025 21:40:57 +0000
Message-ID: <301337.c2848820324@nixpkgs.nixlore.dev>
In-Reply-To: <301337@nixpkgs.nixlore.dev>
References: <301337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301337#issuecomment-2848820324
X-GitHub-Login: m-kuzmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to make my homed user work with NixOS and one of the first issues is that I cannot install packages like you usually can with `users.users.<name>.packages` because that has the side effect of creating an `/etc/passwd` entry. I've written this module, which I use in my local NixOS config:
https://github.com/m-kuzmin/flake.nix/blob/main/nixos-modules/homed-users.nix
```nix
users.homed.users.alice.packages = with pkgs; [
  firefox
];
```
It is a very "hacked my own little thing do not make this a standard" type of module. Since at the moment I only need to install packages, I've stolen the code from https://github.com/NixOS/nixpkgs for that particular functionality to make it work. Works well in the sense that I can install my favorite apps for my user only. The API should probably conform to whatever vision nixpkgs has for the users attrset (since it also includes SQL users I think).

Ideally, however, I am hoping that my NixOS system config can be completely decoupled from the homed user config. Since these home directories are portable, why not just store the nix config alongside the home folder? I am worried that the space in the systemd token is too small for NixOS to put anything in it so perhaps some other place?

I am sure home-manager standalone can fix that problem, but this time, I'm writing my config without home-manager because I can (probably). I've heard it being done so why not.
