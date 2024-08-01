From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [24.05] backport fcgiwrap instances fix for local privilege escalation issue
Date: Thu, 01 Aug 2024 18:34:41 +0000
Message-ID: <331465.rc1700646253@nixpkgs.nixlore.dev>
In-Reply-To: <331465.rc1700547124@nixpkgs.nixlore.dev>
References: <331465@nixpkgs.nixlore.dev> <331465.rc1700547124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331465#discussion_r1700646253
X-GitHub-Login: minijackson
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

> I personally feel that a warning is not sufficient and that insecure configurations should be a hard error, because otherwise it’s likely they won’t be surfaced through automatic update pipelines etc.; however I realize there is a compatibility cost here.

I think the biggest issue with that, especially on the stable channel, is that for people using the auto-upgrade and not really monitoring their machine, it would block other compatible security upgrades. Like for example the recent curl CVE.
