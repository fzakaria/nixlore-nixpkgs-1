From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: package und use upstream systemd unit
Date: Wed, 29 May 2024 18:49:22 +0000
Message-ID: <313634.rc1619337876@nixpkgs.nixlore.dev>
In-Reply-To: <313634.rc1609960417@nixpkgs.nixlore.dev>
References: <313634@nixpkgs.nixlore.dev> <313634.rc1609960417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313634#discussion_r1619337876
X-GitHub-Login: pacien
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

Removed usage of `DynamicUser` in:
https://github.com/NixOS/nixpkgs/pull/315697
