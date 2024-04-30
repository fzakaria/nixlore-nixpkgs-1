From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ITD (InfiniTime Daemon) tries reading config from `/etc` rather than nix store
Date: Tue, 30 Apr 2024 11:46:34 +0000
Message-ID: <307920.c2085109723@nixpkgs.nixlore.dev>
In-Reply-To: <307920@nixpkgs.nixlore.dev>
References: <307920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307920#issuecomment-2085109723
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently you have to create the configuration file manually:
```sh
$ mkdir -p ~/.config/itd
$ cp $(nix-build '<nixpkgs>' -A itd)/etc/itd.toml ~/.config/itd/
```
And then `itd` should start properly.
