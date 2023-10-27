From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add openFirewall option
Date: Fri, 27 Oct 2023 17:03:35 +0000
Message-ID: <262408.rc1374839794@nixpkgs.nixlore.dev>
In-Reply-To: <262408.patch.9407ed628de3@nixpkgs.nixlore.dev>
References: <262408@nixpkgs.nixlore.dev> <262408.patch.9407ed628de3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262408#discussion_r1374839794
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

I'm not sure about nixos convention, but: could we make this true by default? The port in question only serves WireGuard and another cryptographic UDP protocol with similar semantics, which means unless you have the correct keys to talk to it, it will not respond to you in any way.

So, it's unusual in the sense that opening the port in the firewall has only benefits: it improves Tailscale connectivity for this machine, but does not expose anything unexpectedly to third parties.
