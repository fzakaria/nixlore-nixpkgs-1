From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add openFirewall option
Date: Fri, 27 Oct 2023 18:43:11 +0000
Message-ID: <262408.rc1374932531@nixpkgs.nixlore.dev>
In-Reply-To: <262408.rc1374839794@nixpkgs.nixlore.dev>
References: <262408@nixpkgs.nixlore.dev> <262408.rc1374839794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262408#discussion_r1374932531
X-GitHub-Login: tomfitzhenry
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

I've merged this, because it's a step in the right direction (thanks Evan!).

I see `services.wgautomesh.openFirewall` and `services.avahi.openFirewall` are enabled by default, the former possibly for similar reasons as discussed in this thread.

There might be opportunity for figuring out a right criteria for which services should be open by default. I don't have strong opinions either way, but I know some do, so an RFC might be the best place to figure that out.

... or maybe I do have an opinion: more reachability would be a nice outcome! :)
