From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: fix permissions for some collectors
Date: Mon, 09 Sep 2024 01:28:20 +0000
Message-ID: <340073.rc1749437797@nixpkgs.nixlore.dev>
In-Reply-To: <340073.patch.b4bcec16a007@nixpkgs.nixlore.dev>
References: <340073@nixpkgs.nixlore.dev> <340073.patch.b4bcec16a007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340073#discussion_r1749437797
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -225,6 +253,37 @@ in {
> [...]
>      environment.etc."netdata/conf.d".source = configDirectory;
>  
> +
> +    systemd.tmpfiles.settings = lib.mkIf cfg.package.withNdsudo {
> +      "95-netdata-ndsudo" = {
> +        "/var/lib/netdata/ndsudo" = {
> +          "d" = {
> +            mode = "0750";

Got it to work with `0550`
