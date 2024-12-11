From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```onedrive v2.5.3``` service does not exist
Date: Wed, 11 Dec 2024 13:36:50 +0000
Message-ID: <363336.c2536014079@nixpkgs.nixlore.dev>
In-Reply-To: <363336@nixpkgs.nixlore.dev>
References: <363336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363336#issuecomment-2536014079
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a typo. The service is named as such so you can have different configs, its from upstream. You can see our launcher script [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/onedrive.nix).
`onedrive@onedrive.service` syncs based on the config in `~/.config/onedrive`. You could have another config folder to sync from a different drive as well.  The launcher script would start all of them at login.

Have you setup onedrive again after reinstalling? Just `onedrive` in a term should tell you.

Can you manually start `systemctl --user start onedrive@onedrive` then `systemctl --user status onedrive@onedrive`? You have the `onedrive@` service file in the nix store in `<hash>-unit-onedrive-.service` so I'm not sure why its not starting.
