From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sun, 01 Dec 2024 15:59:50 +0000
Message-ID: <354543.rc1864938604@nixpkgs.nixlore.dev>
In-Reply-To: <354543.rc1864934331@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.rc1864934331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1864938604
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -840,6 +842,7 @@ mapAliases {
>    nextcloud27Packages = throw "Nextcloud27 is EOL!"; # Added 2024-06-25
>    nagiosPluginsOfficial = monitoring-plugins;
>    neochat = libsForQt5.kdeGear.neochat; # added 2022-05-10
> +  nerdfonts = throw "nerdfonts has been separated into individual font packages under the namespace nerd-fonts"; # Added 2024-11-09

Just additional notes: this can hardly be made really backward-compatible without more cumbersome workarounds, because the font files are now inside the `<fontDirName>` sub-directory of `$out/share/fonts/{opentype,truetype}/NerdFonts`, rather than directly inside the latter. Despite of this, simple "end use" with automatic indexing should not fail.
