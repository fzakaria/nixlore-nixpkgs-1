From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/librenms: Add documentation and an option for syslog
Date: Mon, 02 Jun 2025 14:11:39 +0000
Message-ID: <410533.rc2121275953@nixpkgs.nixlore.dev>
In-Reply-To: <410533.rc2121089087@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev> <410533.rc2121089087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533#discussion_r2121275953
X-GitHub-Login: Nebucatnetzer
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

I'm personally not that much of a fan of this, as setting the firewall option is very easy.
In general I feel that hiding too many things behind options benefits the user in the long run.
The main module doesn't have an option for the firewall as well btw.

However I will add it if this should be standard.
