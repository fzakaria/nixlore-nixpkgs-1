From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scion: init
Date: Sun, 24 Mar 2024 22:31:14 +0000
Message-ID: <298737.rc1536925970@nixpkgs.nixlore.dev>
In-Reply-To: <298737.patch.99e488e2df09@nixpkgs.nixlore.dev>
References: <298737@nixpkgs.nixlore.dev> <298737.patch.99e488e2df09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298737#discussion_r1536925970
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/scion/scion.nix b/nixos/modules/services/networking/scion/scion.nix
> @@ -0,0 +1,39 @@
> [...]
> +    services.scion = {
> +      scion-dispatcher.enable = true;
> +      scion-daemon.enable = true;
> +      scion-router.enable = true;
> +      scion-control.enable = true;
> +    };
> +    assertions = [
> +      { assertion = cfg.bypassBootstrapWarning == true;

Sensible default given whats needed to get an SCION AS into an ISD
