From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: package und use upstream systemd unit
Date: Wed, 22 May 2024 13:29:54 +0000
Message-ID: <313634.rc1609960417@nixpkgs.nixlore.dev>
In-Reply-To: <313634.patch.336232debdc9@nixpkgs.nixlore.dev>
References: <313634@nixpkgs.nixlore.dev> <313634.patch.336232debdc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313634#discussion_r1609960417
X-GitHub-Login: SuperSandro2000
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

Running a service that stores a none negligible amount of data on disk as DynamicUser, is usually not a great idea. It takes longer to start the service and also when the service is stopped, the owner of the files is obfuscated.
