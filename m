From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sun, 01 Dec 2024 16:15:55 +0000
Message-ID: <354543.rc1864942864@nixpkgs.nixlore.dev>
In-Reply-To: <354543.rc1864934331@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.rc1864934331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1864942864
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -840,6 +842,7 @@ mapAliases {
>    nextcloud27Packages = throw "Nextcloud27 is EOL!"; # Added 2024-06-25
>    nagiosPluginsOfficial = monitoring-plugins;
>    neochat = libsForQt5.kdeGear.neochat; # added 2022-05-10
> +  nerdfonts = throw "nerdfonts has been separated into individual font packages under the namespace nerd-fonts"; # Added 2024-11-09

I think that what @lunagl wanted is simply that the `nerdfonts` attribute will be evaluated to a `symlinkJoin` derivation that incldues all fonts... I think we discussed this here, and we decided not to do that eventually.
