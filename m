From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librenms-agent: init, nixos/librenms-agent: init
Date: Thu, 04 Jan 2024 23:03:14 +0000
Message-ID: <271427.rc1442340679@nixpkgs.nixlore.dev>
In-Reply-To: <271427.patch.43e74cc1898f@nixpkgs.nixlore.dev>
References: <271427@nixpkgs.nixlore.dev> <271427.patch.43e74cc1898f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271427#discussion_r1442340679
X-GitHub-Login: pbsds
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

```suggestion
      serviceConfig = lib.mkMerge [
        {
          ExecStart = lib.getExe cfg.package;
          StandardOutput = "socket";
        }
        (lib.mkIf (cfg.ipAddressAllow != []) {
          IPAddressDeny = "any";
          IPAddressAllow = cfg.ipAddressAllow;
        })
      ];
```
