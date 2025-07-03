From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/librenms: Add documentation and an option for syslog
Date: Thu, 03 Jul 2025 12:43:56 +0000
Message-ID: <410533.rc2182691259@nixpkgs.nixlore.dev>
In-Reply-To: <410533.rc2121089087@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev> <410533.rc2121089087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533#discussion_r2182691259
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/librenms.nix b/nixos/tests/librenms.nix
> @@ -16,6 +21,10 @@ in
>        jq
>      ];
>  
> +    networking.firewall.allowedUDPPorts = [
> +      514

Especially with this, I would say the default `openFirewall` option that most applications ship should be extended to account for things like source address or subnet. Especially for this, you don't want to just open the port. So for the time being, the absence of the option is the better alternative.
