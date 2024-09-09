From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: fix permissions for some collectors
Date: Mon, 09 Sep 2024 01:28:41 +0000
Message-ID: <340073.rc1749437945@nixpkgs.nixlore.dev>
In-Reply-To: <340073.rc1747045067@nixpkgs.nixlore.dev>
References: <340073@nixpkgs.nixlore.dev> <340073.rc1747045067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340073#discussion_r1749437945
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -225,6 +253,29 @@ in {
> [...]
>      environment.etc."netdata/conf.d".source = configDirectory;
>  
> +
> +    systemd.tmpfiles.settings = lib.mkIf cfg.package.withNdsudo {
> +      "95-netdata-ndsudo" = {
> +        "/run/netdata/ndsudo/ndsudo" = {
> +          "L+" = {
> +            mode = "0755";

Got it to work with `0550`. I guess more restrictive is better and netdata does not need to be able to modify the binaries.
