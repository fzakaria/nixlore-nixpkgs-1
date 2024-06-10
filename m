From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ydotool: Make group configurable
Date: Mon, 10 Jun 2024 21:36:07 +0000
Message-ID: <317138.rc1633855594@nixpkgs.nixlore.dev>
In-Reply-To: <317138.rc1633832195@nixpkgs.nixlore.dev>
References: <317138@nixpkgs.nixlore.dev> <317138.rc1633832195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317138#discussion_r1633855594
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ydotool.nix b/nixos/modules/programs/ydotool.nix
> @@ -14,23 +14,32 @@ in
> [...]
>    };
>  
> -  config = lib.mkIf cfg.enable {
> -    users.groups.ydotool = { };
> +  config = let
> +    runtimeDirectory = "ydotoold";
> +  in lib.mkIf cfg.enable {
> +    users.groups."${config.programs.ydotool.group}" = { };

I disagree. It's used in three places, and it's not obvious how they're related without this variable.
