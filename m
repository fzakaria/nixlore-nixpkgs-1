From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: start killing all the per-extension options
Date: Sun, 22 Oct 2023 17:53:35 +0000
Message-ID: <262623.rc1367945216@nixpkgs.nixlore.dev>
In-Reply-To: <262623.rc1367945088@nixpkgs.nixlore.dev>
References: <262623@nixpkgs.nixlore.dev> <262623.rc1367945088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262623#discussion_r1367945216
X-GitHub-Login: K900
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

I really don't want to have another list of all the extensions here...
