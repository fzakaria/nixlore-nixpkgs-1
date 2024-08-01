From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [24.05] backport fcgiwrap instances fix for local privilege escalation issue
Date: Thu, 01 Aug 2024 17:32:03 +0000
Message-ID: <331465.rc1700557735@nixpkgs.nixlore.dev>
In-Reply-To: <331465.patch.8931f18bfaf7@nixpkgs.nixlore.dev>
References: <331465@nixpkgs.nixlore.dev> <331465.patch.8931f18bfaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331465#discussion_r1700557735
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/fcgiwrap.nix b/nixos/modules/services/web-servers/fcgiwrap.nix
> @@ -4,50 +4,65 @@ with lib;
> [...]
>      };
>    };
> 
>    config = mkIf cfg.enable {
> +    warnings = [
> +      ''
> +        The fcgiwrap module is configured with a global shared instance.
> +        This has security implications: <TODO: advisory link>.

Same as https://github.com/NixOS/nixpkgs/pull/331465#discussion_r1700547124
