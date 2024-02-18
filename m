From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add services.atuin.package option
Date: Sun, 18 Feb 2024 15:46:23 +0000
Message-ID: <289754.rc1493792703@nixpkgs.nixlore.dev>
In-Reply-To: <289754.rc1493782373@nixpkgs.nixlore.dev>
References: <289754@nixpkgs.nixlore.dev> <289754.rc1493782373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289754#discussion_r1493792703
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -8,6 +8,12 @@ in
>      services.atuin = {
>        enable = lib.mkEnableOption (mdDoc "Atuin server for shell history sync");
>  
> +      package = mkOption {
> +        type = types.package;
> +        default = [ "atuin" ];
> +        description = mdDoc "Atuin package to use.";
> +      };

Apologies! I was overcomplicating things. Didn't realize the `mkPackageOption` basically does everything for you.
