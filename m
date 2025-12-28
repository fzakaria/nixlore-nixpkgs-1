From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: add defaultInterfaces option
Date: Sun, 28 Dec 2025 20:40:07 +0000
Message-ID: <288926.rc2649916795@nixpkgs.nixlore.dev>
In-Reply-To: <288926.rc2649366351@nixpkgs.nixlore.dev>
References: <288926@nixpkgs.nixlore.dev> <288926.rc2649366351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288926#discussion_r2649916795
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -278,13 +278,35 @@ in
>          '';
>        };
>  
> +      defaultInterfaces = lib.mkOption {

That's not enough; If the user specifies `defaultInterfaces = [ ]` they either 
- made a mistake, and so we should show a warning or error
- want the defaults to apply to no interfaces, ie disable them entirely. This is probably rare enough that it's fine to not support that, but it's not fine to do the opposite.
