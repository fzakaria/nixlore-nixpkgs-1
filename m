From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: package und use upstream systemd unit
Date: Fri, 24 May 2024 13:50:18 +0000
Message-ID: <313634.rc1613519820@nixpkgs.nixlore.dev>
In-Reply-To: <313634.rc1609960417@nixpkgs.nixlore.dev>
References: <313634@nixpkgs.nixlore.dev> <313634.rc1609960417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313634#discussion_r1613519820
X-GitHub-Login: oddlama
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

if users choose sqlite it will probably store a lot of data in its directory.
