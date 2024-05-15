From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: fix data corruption on shutdown
Date: Wed, 15 May 2024 16:47:05 +0000
Message-ID: <311971.rc1601961824@nixpkgs.nixlore.dev>
In-Reply-To: <311971.patch.9d8bf352fcbd@nixpkgs.nixlore.dev>
References: <311971@nixpkgs.nixlore.dev> <311971.patch.9d8bf352fcbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311971#discussion_r1601961824
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -190,5 +190,25 @@ in
>          );
>        };
>      };
> +
> +    # K3s doesn't stop containers when service is stopped.
> +    # On host shutdown, containers are still running and needs to be stopped for avoiding data corruption.
> +    systemd.services.killall-k3s = {

```suggestion
    systemd.services.killall-k3s = mkIf cfg.enableKillAll {
```

With the following in the proper place above: 

```
enableKillAll = mkOption {
      type = types.bool;
      default = false;
      description = ''
        Execute k3s-killall.sh on shutdown.

        The killall script cleans up containers, K3s directories, and networking components while also removing the iptables chain with all the associated rules for the default k3s use cases. The cluster data will not be deleted.
      '';
};
```
