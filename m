From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/os-release: make default_hostname distribution default
Date: Thu, 28 Nov 2024 08:26:53 +0000
Message-ID: <359571.rc1861719866@nixpkgs.nixlore.dev>
In-Reply-To: <359571.patch.5a6ea278da9a@nixpkgs.nixlore.dev>
References: <359571@nixpkgs.nixlore.dev> <359571.patch.5a6ea278da9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359571#discussion_r1861719866
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -41,7 +41,7 @@ let
>        IMAGE_VERSION = optionalString (config.system.image.version != null) config.system.image.version;
>        VARIANT = optionalString (cfg.variantName != null) cfg.variantName;
>        VARIANT_ID = optionalString (cfg.variant_id != null) cfg.variant_id;
> -      DEFAULT_HOSTNAME = config.networking.fqdnOrHostName;
> +      DEFAULT_HOSTNAME = optionalString (config.networking.hostName != "") config.networking.fqdnOrHostName;

I may be misunderstanding the manual page, but I think both implementations are incorrect. This setting should not deviate from the distribution default, which is `config.system.nixos.distroId`. An user setting a different hostname should not alter the distribution default.
```suggestion
      DEFAULT_HOSTNAME = config.system.nixos.distroId;
```
