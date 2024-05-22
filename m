From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: package und use upstream systemd unit
Date: Wed, 22 May 2024 13:41:40 +0000
Message-ID: <313634.rc1609987025@nixpkgs.nixlore.dev>
In-Reply-To: <313634.rc1609960417@nixpkgs.nixlore.dev>
References: <313634@nixpkgs.nixlore.dev> <313634.rc1609960417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313634#discussion_r1609987025
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -73,61 +73,56 @@ in {
> [...]
> +            ""
> +            "${cfg.package}/bin/stalwart-mail --config=${configFile}"
> +          ];
> +
> +          StandardOutput = "journal";
> +          StandardError = "journal";
> +
> +          DynamicUser = true;

does it store that much on disk or does it use databases such as rocksdb for that?
