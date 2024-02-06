From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Tue, 06 Feb 2024 01:46:08 +0000
Message-ID: <284507.rc1479128944@nixpkgs.nixlore.dev>
In-Reply-To: <284507.patch.8ba61ebb8acb@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.patch.8ba61ebb8acb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1479128944
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -124,19 +149,28 @@ in
> [...]
> -      toml.generate "containers.conf" cfg.containersConf.settings;
> -
> -    environment.etc."containers/storage.conf".source =
> -      toml.generate "storage.conf" cfg.storage.settings;
> +    environment.etc = let
> +      cdiConfigurationFiles = (lib.attrsets.mapAttrs'
> +        (name: value:
> +          lib.attrsets.nameValuePair (builtins.concatStringsSep "/" ["cdi" (name + ".json")])

Lists and other non-stringy types are awesome, but maybe in this case `"cdi/${name}.json"` would've been easier to read
