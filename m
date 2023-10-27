From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add openFirewall option
Date: Fri, 27 Oct 2023 18:11:44 +0000
Message-ID: <262408.rc1374901811@nixpkgs.nixlore.dev>
In-Reply-To: <262408.rc1374839794@nixpkgs.nixlore.dev>
References: <262408@nixpkgs.nixlore.dev> <262408.rc1374839794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262408#discussion_r1374901811
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -31,6 +31,12 @@ in {
>  
>      package = lib.mkPackageOptionMD pkgs "tailscale" {};
>  
> +    openFirewall = mkOption {
> +      default = false;

I think the convention is fine in general, but the _intent_ of that convention doesn't make sense in Tailscale's case because there is no downside to opening the firewall, whereas most other services, firewalling is an important admin decision.

That said... nixos users are already used to telling every service they run to open the firewall, so it's not like it's going to be surprising for people :shrug: Someday I would like to have the fight to open the firewall by default for tailscale, but having the option as a first step and sticking to the general convention sounds fine.

Congrats on your first NixOS PR by the way! Welcome aboard, and thanks for fixing stuff for everyone :)
