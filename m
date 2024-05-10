From: "aca" <aca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add extraSetFlags to configure daemon
Date: Fri, 10 May 2024 17:56:16 +0000
Message-ID: <309551.rc1597053782@nixpkgs.nixlore.dev>
In-Reply-To: <309551.rc1596363998@nixpkgs.nixlore.dev>
References: <309551@nixpkgs.nixlore.dev> <309551.rc1596363998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309551#discussion_r1597053782
X-GitHub-Login: aca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -115,7 +115,9 @@ in {
>        script = ''
>          status=$(${config.systemd.package}/bin/systemctl show -P StatusText tailscaled.service)
>          if [[ $status != Connected* ]]; then

I used it to set option like this.
```
services.tailscale.enable = true;
services.tailscale.useRoutingFeatures = "both";
services.tailscale.extraUpFlags = [ "--ssh" "--advertise-exit-node" ];
```

I think you are correct. I misunderstood the action. Didn't know there was set command.
