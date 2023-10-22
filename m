From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: start killing all the per-extension options
Date: Sun, 22 Oct 2023 17:56:24 +0000
Message-ID: <262623.rc1367945684@nixpkgs.nixlore.dev>
In-Reply-To: <262623.rc1367945088@nixpkgs.nixlore.dev>
References: <262623@nixpkgs.nixlore.dev> <262623.rc1367945088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262623#discussion_r1367945684
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -204,46 +246,31 @@ in
> [...]
> -    };
> +    nativeMessagingHosts = ({
> +      packages = mkOption {
> +        type = types.listOf types.package;
> +        default = [];
> +        description = mdDoc ''
> +          Additional packages containing native messaging hosts that should be made available to Firefox extensions.
> +        '';

Fair point, there would be a lot of packages if we listed them all.
