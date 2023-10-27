From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add openFirewall option
Date: Fri, 27 Oct 2023 17:23:27 +0000
Message-ID: <262408.rc1374860926@nixpkgs.nixlore.dev>
In-Reply-To: <262408.rc1374839794@nixpkgs.nixlore.dev>
References: <262408@nixpkgs.nixlore.dev> <262408.rc1374839794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262408#discussion_r1374860926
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

https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-modules notes:

> enabling a module should not open firewall ports by default

I can see the argument for open-by-default, based on Wireguard's silent-without-authentication, but don't think that's sufficient to override the general [consensus](https://github.com/NixOS/nixpkgs/issues/19504#issuecomment-253458728) on this topic.

Perhaps https://tailscale.com/kb/1063/install-nixos/ is a better place for users to be advised to open the firewall?
