From: "aca" <aca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add extraSetFlags to configure daemon
Date: Sun, 15 Sep 2024 10:03:26 +0000
Message-ID: <309551.rc1760011717@nixpkgs.nixlore.dev>
In-Reply-To: <309551.rc1596363998@nixpkgs.nixlore.dev>
References: <309551@nixpkgs.nixlore.dev> <309551.rc1596363998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309551#discussion_r1760011717
X-GitHub-Login: aca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -115,7 +115,9 @@ in {
>        script = ''
>          status=$(${config.systemd.package}/bin/systemctl show -P StatusText tailscaled.service)
>          if [[ $status != Connected* ]]; then

I wrote this PR because I was not using "authkey" option and there was no way to configure daemon in nix. #276912 
Rebuild / Reboot or restarting oneshot service as you mentioned makes this option work. 
I admit that this option is tricky.. but believe necessary. It might need to change how it should work, but couldn't find better solution...

```
services.tailscale.enable = true;
services.tailscale.useRoutingFeatures = "both";
services.tailscale.extraSetFlags = ["--ssh" "--advertise-exit-node=true"];
```
