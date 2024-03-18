From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/garage: add env-var wrapper for admin cli
Date: Mon, 18 Mar 2024 20:36:57 +0000
Message-ID: <294542.rc1529242753@nixpkgs.nixlore.dev>
In-Reply-To: <294542.patch.9ec0e31f79d6@nixpkgs.nixlore.dev>
References: <294542@nixpkgs.nixlore.dev> <294542.patch.9ec0e31f79d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294542#discussion_r1529242753
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -75,7 +85,16 @@ in
>        source = configFile;
>      };
>  
> -    environment.systemPackages = [ cfg.package ]; # For administration
> +    # For administration
> +    environment.systemPackages = if cfg.environmentFile != null

suggestion: I don't think we need to branch in this place, we should always pass the wrapper, worst case, there's no environment file and it fallback gracefully to an exec to the binary.
