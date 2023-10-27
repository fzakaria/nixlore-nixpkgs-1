From: "evandeaubl" <evandeaubl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add openFirewall option
Date: Fri, 27 Oct 2023 17:46:40 +0000
Message-ID: <262408.rc1374881036@nixpkgs.nixlore.dev>
In-Reply-To: <262408.rc1374839794@nixpkgs.nixlore.dev>
References: <262408@nixpkgs.nixlore.dev> <262408.rc1374839794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262408#discussion_r1374881036
X-GitHub-Login: evandeaubl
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

I did explicitly stick to the convention of not opening the firewall by default per that guideline. That said, it was an initial surprise as a user to enable Tailscale, and everything was talking through relays. I figured having the option like many other services would serve as a reminder, without needing to change the default.

Also, I wasn't going to break a key NixOS convention in my first contribution. 😄
