From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Wed, 15 Jan 2025 22:39:36 +0000
Message-ID: <373576.rc1917427535@nixpkgs.nixlore.dev>
In-Reply-To: <373576.rc1917422114@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.rc1917422114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1917427535
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
> @@ -27,6 +41,31 @@ in
>          '';
>        };
>  
> +      settings = lib.mkOption {
> +        inherit (settingsFormat) type;
> +        description = "An attribute set containing Sonarr configuration settings.";

Ah yeah completely zapped the backwards compatibility of `settings`.

We can make it `nullOr` and `null` by default, which would make it a no-op.
