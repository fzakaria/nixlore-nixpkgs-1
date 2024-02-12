From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Mon, 12 Feb 2024 22:34:51 +0000
Message-ID: <287236.rc1486873126@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1486873126
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,418 @@
> [...]
>  
> -              path = with pkgs; [ openresolv ];
> +          serviceConfig = {
> +            ExecStart = "${getExe client.wrapper} service run";
> +            Restart = "always";
>  
> -              inherit environment;
> +            # see https://github.com/netbirdio/netbird/issues/1079#issuecomment-1823180247

I fail to see how this issue is relevant to our case, you don't set `LogDirectory` as it is unused when using console and thus will not happen here
