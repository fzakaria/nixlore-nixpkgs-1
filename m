From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librenms-agent: init, nixos/librenms-agent: init
Date: Sun, 03 Dec 2023 22:28:25 +0000
Message-ID: <271427.rc1413220272@nixpkgs.nixlore.dev>
In-Reply-To: <271427.rc1413201638@nixpkgs.nixlore.dev>
References: <271427@nixpkgs.nixlore.dev> <271427.rc1413201638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271427#discussion_r1413220272
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms-agent.nix b/nixos/modules/services/monitoring/librenms-agent.nix
> @@ -0,0 +1,59 @@
> [...]
> +    };
> +
> +    systemd.services."librenms-agent@" = {
> +      description = "Check_MK LibreNMS Agent Service";
> +      after = [ "network.target" "librenms-agent.socket" ];
> +      requires = [ "librenms-agent.socket" ];
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe cfg.package}";

@SuperSandro2000 , thanks. Please re-review.
