From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [24.05] backport fcgiwrap instances fix for local privilege escalation issue
Date: Sat, 03 Aug 2024 00:06:22 +0000
Message-ID: <331465.rc1702412752@nixpkgs.nixlore.dev>
In-Reply-To: <331465.rc1700547124@nixpkgs.nixlore.dev>
References: <331465@nixpkgs.nixlore.dev> <331465.rc1700547124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331465#discussion_r1702412752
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

Throwing an evaluation error is pretty much exactly the same behaviour as marking packages with `knownVulnerabilities`, which is a normal thing we do all the time to let people know that they are depending on vulnerable software, including in the stable branch. If we want to decide we should do something more nuanced, then it should address the far more common case of `knownVulnerabilities` first. In the meantime, we already have established precedent that we block builds of known‐insecure configurations by default and that you need to monitor failed updates to ensure you get updates (as of course you would have to anyway). This does not impact availability because failing to upgrade the system does not take down the existing one.
