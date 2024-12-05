From: "StatelessCat" <StatelessCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ITD (InfiniTime Daemon) tries reading config from `/etc` rather than nix store
Date: Thu, 05 Dec 2024 11:23:31 +0000
Message-ID: <307920.c2520034337@nixpkgs.nixlore.dev>
In-Reply-To: <307920@nixpkgs.nixlore.dev>
References: <307920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307920#issuecomment-2520034337
X-GitHub-Login: StatelessCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently you have to create the configuration file manually:
>
> ```shell
> $ mkdir -p ~/.config/itd
> $ cp $(nix-build '<nixpkgs>' -A itd)/etc/itd.toml ~/.config/itd/
> ```
>
> And then `itd` should start properly.

Thanks, but it's not working here (Ubuntu 24.04)
```
$ systemctl --user restart itd
```
```
$ cp $(nix-build '<nixpkgs>' -A itd)/etc/itd.toml ~/.config/itd/

OUTPUT: 
error: getting status of /nix/var/nix/daemon-socket/socket: Permission denied
```
```
$ itctl firmware upgrade -a pinetime-mcuboot-app-dfu-1.15.0.zip 

OUTPUT: 
12:21PM FTL Error while running app error="dial unix /tmp/itd/socket: connect: no such file or directory"
```
