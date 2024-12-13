From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: move nix.nixPath into nix.settings.nix-path
Date: Fri, 13 Dec 2024 13:49:01 +0000
Message-ID: <336545.rc1883964443@nixpkgs.nixlore.dev>
In-Reply-To: <336545.rc1730395444@nixpkgs.nixlore.dev>
References: <336545@nixpkgs.nixlore.dev> <336545.rc1730395444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336545#discussion_r1883964443
X-GitHub-Login: SuperSandro2000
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

So we keep it?
