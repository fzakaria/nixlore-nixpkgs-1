From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [24.05] backport fcgiwrap instances fix for local privilege escalation issue
Date: Fri, 02 Aug 2024 08:49:07 +0000
Message-ID: <331465.rc1701521486@nixpkgs.nixlore.dev>
In-Reply-To: <331465.rc1700547124@nixpkgs.nixlore.dev>
References: <331465@nixpkgs.nixlore.dev> <331465.rc1700547124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331465#discussion_r1701521486
X-GitHub-Login: emilazy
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

A warnings/notification system that actually works is an important thing that we’re missing across the entirety of Nixpkgs and NixOS. It would be a big improvement, and there has already been some work on similar things in terms of the problems infrastructure for packages. However, it would take a lot more energy and time than giving advice on this issue.

I think “literally thousands” is an exaggeration. Linux platform security is not in a great state, but it is not *that* bad, especially in a server environment. The existence of other vulnerabilities shouldn’t stop us correctly handling this one.

I reject the idea that letting someone know their system lets *any local user* escalate to root constitutes “harassment”. I think you have made your position very clear by now, however.
