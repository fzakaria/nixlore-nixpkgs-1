From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [24.05] backport fcgiwrap instances fix for local privilege escalation issue
Date: Thu, 01 Aug 2024 17:23:20 +0000
Message-ID: <331465.rc1700547124@nixpkgs.nixlore.dev>
In-Reply-To: <331465.patch.8931f18bfaf7@nixpkgs.nixlore.dev>
References: <331465@nixpkgs.nixlore.dev> <331465.patch.8931f18bfaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331465#discussion_r1700547124
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
> @@ -165,29 +175,66 @@ in
>        message = "Exactly one of services.cgit.${vhost}.scanPath or services.cgit.${vhost}.repos must be set.";
>      }) cfgs;
> 
> -    services.fcgiwrap.enable = true;
> +    warnings = flatten (flip mapAttrsToList cfgs (inst: cfg:
> +      optional (cfg.user == "root") ''
> +        `services.cgit.${inst}` is configured to run as root.
> +        This has security implications: <TODO: advisory link>.

I'm not sure whether it's usual to post an advisory link in evaluation warnings, but it seems useful to me.

Nevertheless, here's a draft for the advisory:
https://gist.github.com/pacien/82119f8e1a6569c5b12bf0f75ecc3b9a
I'd appreciate a review for it as well.
