From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: package und use upstream systemd unit
Date: Fri, 24 May 2024 16:49:45 +0000
Message-ID: <313634.rc1613766326@nixpkgs.nixlore.dev>
In-Reply-To: <313634.rc1609960417@nixpkgs.nixlore.dev>
References: <313634@nixpkgs.nixlore.dev> <313634.rc1609960417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313634#discussion_r1613766326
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

The issue with DynamicUser, as I understand it, is that it runs `chown` each time the service starts and stops, which can be problematic for services storing a large number of files on disk (regardless of their byte size).

As configured by default in the module, Stalwart will use:
- an sqlite database, generating a single (big) file, which is not an issue,
- but also a blob store with one file on disk for each message, which is going to be an issue.

Therefore, we might indeed have to reserve an UID and move to a static user for this service. This can be treated in another PR not to block this one though.
