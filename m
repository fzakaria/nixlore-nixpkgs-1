From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: start killing all the per-extension options
Date: Sat, 21 Oct 2023 22:46:28 +0000
Message-ID: <262623.rc1367807741@nixpkgs.nixlore.dev>
In-Reply-To: <262623.rc1367807506@nixpkgs.nixlore.dev>
References: <262623@nixpkgs.nixlore.dev> <262623.rc1367807506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262623#discussion_r1367807741
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -204,46 +246,35 @@ in
> [...]
> -      gsconnect = "GSConnect support";
> -      jabref = "JabRef support";
> -      passff = "PassFF support";
> -      tridactyl = "Tridactyl support";
> -      ugetIntegrator = "Uget Integrator support";
> -    };
> +    nativeMessagingHosts = ({
> +      packages = mkOption {

I'd like to eventually just get rid of all the options and make `nativeMessagingHosts` a list.
