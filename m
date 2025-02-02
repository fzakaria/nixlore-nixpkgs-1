From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana-to-ntfy: init at 0-unstable-2025-01-25
Date: Sun, 02 Feb 2025 23:53:01 +0000
Message-ID: <378675.rc1938621968@nixpkgs.nixlore.dev>
In-Reply-To: <378675.patch.fbd78fe40d97@nixpkgs.nixlore.dev>
References: <378675@nixpkgs.nixlore.dev> <378675.patch.fbd78fe40d97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378675#discussion_r1938621968
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-to-ntfy.nix b/nixos/modules/services/monitoring/grafana-to-ntfy.nix
> @@ -0,0 +1,125 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.grafana-to-ntfy = {
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];

```suggestion
```

Quoting https://systemd.io/NETWORK_ONLINE/:

> It is strongly recommended not to make use of this target too liberally: for example network server software should generally not pull this in (since server software generally is happy to accept local connections even before any routable network interface is up). Its primary purpose is network client software that cannot operate without network.

IMHO we should move away from `network-online.target` if the software is able to deal with flaky network conditions. I verified that `grafana-to-ntfy` will send [an error http status to grafana/alertmanager if the ntfy server can't be reached](https://github.com/kittyandrew/grafana-to-ntfy/blob/master/src/main.rs#L57-L69). Thus we can safely remove the dependencies.
