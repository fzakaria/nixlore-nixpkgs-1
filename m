From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/garage: add env-var wrapper for admin cli
Date: Sun, 17 Mar 2024 11:41:28 +0000
Message-ID: <294542.rc1527483561@nixpkgs.nixlore.dev>
In-Reply-To: <294542.patch.9ec0e31f79d6@nixpkgs.nixlore.dev>
References: <294542@nixpkgs.nixlore.dev> <294542.patch.9ec0e31f79d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294542#discussion_r1527483561
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -75,7 +75,25 @@ in
> [...]
>  
> -    environment.systemPackages = [ cfg.package ]; # For administration
> +    # For administration
> +    environment.systemPackages = if cfg.environmentFile != null
> +      then [(
> +        # reads the env vars from `cfg.environmentFile` to the garage environment
> +        # makes working with the cli quite a bit nicer
> +        pkgs.writeScriptBin "garage" ''

I think it's a good idea to name this wrapper in the let binding in the upper part of the file, and reference it here.
