From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: nextcloud-setup systemd service fails to start: Config file has leading content, please remove everything
Date: Mon, 13 Jan 2025 14:46:09 +0000
Message-ID: <373147.c2587301143@nixpkgs.nixlore.dev>
In-Reply-To: <373147@nixpkgs.nixlore.dev>
References: <373147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373147#issuecomment-2587301143
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we also "just" run occ upgrade inside the `nextcloud-setup.service` (https://github.com/NixOS/nixpkgs/blob/ed4a395ea001367c1f13d34b1e01aa10290f67d6/nixos/modules/services/web-apps/nextcloud.nix#L1017) .

If i see the implementation correctly its checking if there is a config file (and if not), it executes the installation procedure.
So maybe that is unbreaking your installation.
Possibly you need to re-configure impure content then.

The config file that is by nixos is btw not the `config.php` but the `override.config.php` (https://github.com/NixOS/nixpkgs/blob/ed4a395ea001367c1f13d34b1e01aa10290f67d6/nixos/modules/services/web-apps/nextcloud.nix#L925)
So not sure what nuked the `config.php` on your system but i have doubts that the nixos module is responsible for that.
