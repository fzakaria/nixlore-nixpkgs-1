From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: add option for favicons settings
Date: Mon, 17 Mar 2025 12:25:38 +0000
Message-ID: <389428.rc1998621640@nixpkgs.nixlore.dev>
In-Reply-To: <389428.patch.461be7d8c880@nixpkgs.nixlore.dev>
References: <389428@nixpkgs.nixlore.dev> <389428.patch.461be7d8c880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389428#discussion_r1998621640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -263,8 +293,13 @@ in
> [...]
>  
> -    environment.etc."searxng/limiter.toml" = lib.mkIf (cfg.limiterSettings != { }) {
> -      source = limiterSettingsFile;
> +    environment.etc = {
> +      "searxng/limiter.toml" = lib.mkIf (cfg.limiterSettings != { }) {
> +        source = limiterSettingsFile;
> +      };
> +      "searxng/favicons.toml" = lib.mkIf (cfg.faviconsSettings != { }) {

This should have been sorted alphabetically.
