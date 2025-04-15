From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: allow users to override FQDN
Date: Tue, 15 Apr 2025 08:45:57 +0000
Message-ID: <391522.rc2044004591@nixpkgs.nixlore.dev>
In-Reply-To: <391522.patch.4d537721f777@nixpkgs.nixlore.dev>
References: <391522@nixpkgs.nixlore.dev> <391522.patch.4d537721f777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391522#discussion_r2044004591
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -483,7 +483,6 @@ in
>      };
>  
>      networking.fqdn = mkOption {
> -      readOnly = true;
>        type = types.str;
>        default = if (cfg.hostName != "" && cfg.domain != null)
>          then "${cfg.hostName}.${cfg.domain}"

Can you change the error message below please? After this pr `fqdn` can be set explizitly and is not always derived from hostname and domain name
