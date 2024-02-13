From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 13 Feb 2024 08:45:12 +0000
Message-ID: <287236.rc1487414865@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1486871219@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1486871219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1487414865
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,418 @@
> [...]
> +          serviceConfig = {
> +            ExecStart = "${getExe client.wrapper} service run";
> +            Restart = "always";
>  
> -              inherit environment;
> +            # see https://github.com/netbirdio/netbird/issues/1079#issuecomment-1823180247
> +            CacheDirectory = client.name;
> +            ConfigurationDirectory = client.name;

yeah, dropped it as too irrelevant to current state of affairs
