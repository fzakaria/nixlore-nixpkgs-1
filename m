From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/opendkim: Add selector in multi domain
Date: Tue, 27 May 2025 15:13:02 +0000
Message-ID: <381432.rc2109474318@nixpkgs.nixlore.dev>
In-Reply-To: <381432.patch.a36cde347ce9@nixpkgs.nixlore.dev>
References: <381432@nixpkgs.nixlore.dev> <381432.patch.a36cde347ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381432#discussion_r2109474318
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
> @@ -9,28 +9,50 @@ let
> [...]
> +
> +  args =
> +    if cfg.domainConfigs != { } then
> +      [
> +        "-f"
> +        "-l"
> +        "-p"
> +        cfg.socket

Perhaps it would be good to remove the common args and move them out of the if/else statement ?
