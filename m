From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: move nix.nixPath into nix.settings.nix-path
Date: Sun, 25 Aug 2024 16:56:11 +0000
Message-ID: <336545.rc1730395444@nixpkgs.nixlore.dev>
In-Reply-To: <336545.patch.4dfb0333450e@nixpkgs.nixlore.dev>
References: <336545@nixpkgs.nixlore.dev> <336545.patch.4dfb0333450e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336545#discussion_r1730395444
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
> @@ -76,8 +47,11 @@ in
>      };
>    };
>  
> -  config = mkIf cfg.enable {
> +  imports = [
> +    (lib.mkRenamedOptionModule ["nix" "nixPath"] ["nix" "settings" "nix-path"])

They're not 100% equivalent, but if someone runs into a corner case they should probably simplify anyway, I would think.
