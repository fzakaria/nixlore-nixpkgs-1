From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbpfan: refactor
Date: Fri, 30 May 2025 06:27:35 +0000
Message-ID: <370207.rc2115226364@nixpkgs.nixlore.dev>
In-Reply-To: <370207.patch.0f24eeac44b3@nixpkgs.nixlore.dev>
References: <370207@nixpkgs.nixlore.dev> <370207.patch.0f24eeac44b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370207#discussion_r2115226364
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mbpfan.nix b/nixos/modules/services/misc/mbpfan.nix
> @@ -12,89 +13,49 @@ let
> [...]
>    config = lib.mkIf cfg.enable {
> +    environment.etc."mbpfan.conf".source = cfgfile;
>      boot.kernelModules = [
>        "coretemp"
>        "applesmc"
>      ];
> -    environment.systemPackages = [ cfg.package ];
> -    environment.etc."mbpfan.conf".source = cfgfile;

Thanks for this, changes look good but why remove it from systemPackages?
