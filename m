From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/opendkim: Add selector in multi domain
Date: Wed, 28 May 2025 04:48:59 +0000
Message-ID: <381432.rc2110899167@nixpkgs.nixlore.dev>
In-Reply-To: <381432.rc2109474318@nixpkgs.nixlore.dev>
References: <381432@nixpkgs.nixlore.dev> <381432.rc2109474318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381432#discussion_r2110899167
X-GitHub-Login: liberodark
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

Hi,

In fact, this case isn't really present.
Because we're not talking about the same option:
-x configFile or -x cfg.configFile
To prevent this from being silently disabled, I added an assertion.
To avoid this case.

Best Regards
