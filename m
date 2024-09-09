From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] headscale (module and package): 0.22.3 -> 0.23.0
Date: Mon, 09 Sep 2024 14:59:30 +0000
Message-ID: <340054.rc1750431146@nixpkgs.nixlore.dev>
In-Reply-To: <340054.patch.abb3b0089b3e@nixpkgs.nixlore.dev>
References: <340054@nixpkgs.nixlore.dev> <340054.patch.abb3b0089b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340054#discussion_r1750431146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -424,33 +487,45 @@ in {
> [...]
> -
> -      # Turn off update checks since the origin of our package
> -      # is nixpkgs and not Github.
> -      disable_check_updates = true;
> -
> -      unix_socket = "${runDir}/headscale.sock";
> +    services.headscale.settings =
> +      cliConfig

We want to use mkMerge here
