From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librenms-agent: init, nixos/librenms-agent: init
Date: Tue, 09 Jan 2024 21:34:26 +0000
Message-ID: <271427.rc1446639787@nixpkgs.nixlore.dev>
In-Reply-To: <271427.rc1442340679@nixpkgs.nixlore.dev>
References: <271427@nixpkgs.nixlore.dev> <271427.rc1442340679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271427#discussion_r1446639787
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms-agent.nix b/nixos/modules/services/monitoring/librenms-agent.nix
> @@ -0,0 +1,62 @@
> [...]
> +      after = [ "network.target" "librenms-agent.socket" ];
> +      requires = [ "librenms-agent.socket" ];
> +      serviceConfig = {
> +        ExecStart = lib.getExe cfg.package;
> +        StandardOutput = "socket";
> +        IPAddressDeny = "any";
> +        IPAddressAllow = cfg.ipAddressAllow;
> +      };

@pbsds , should we really do this?

Please note what I mentioned initially.

> In addition, added customizable listenStream and ipAddressAllow options for slightly better security. Since the agent itself has no authentication, I've made ipAddressAllow mandatory.

If you think it doesn't bring any benefit to security, then we can proceed with this change.
